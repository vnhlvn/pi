// What the window's bar shows of Back and Forward and the Pi switcher, as the person chose it: user defaults of the app,
// for every window at once (PiWindow.swift gives them to its bar), and the app's Settings window that changes them
// (Pi Roam › Settings…, ⌘,). By default the bar is as it is without the settings: both at its leading edge.
//
// Hidden, each stays reachable: Back and Forward through the History menu, its keys and the mouse's side buttons
// (PageHistory.swift), the Pis through the Dock's menu and the menu bar item.

import SwiftUI

/// What a window's bar shows, as the person chose it.
struct ToolbarSettings: Equatable {
	/// The user default for `showsBackForward`.
	static let backForwardKey = "showsBackForward"
	/// The user default for `piSwitcher`.
	static let piSwitcherKey = "piSwitcherPlace"

	/// Whether Back and Forward are in the bar.
	var showsBackForward = true
	/// Where the Pi switcher is.
	var piSwitcher = PiSwitcherPlace.leading
}

/// Where the Pi switcher is in the window's bar.
///
/// A stored format (the user default): a case renamed is a choice lost.
enum PiSwitcherPlace: String, CaseIterable {
	/// At the bar's leading edge, after Home.
	case leading
	/// At the bar's trailing edge, before Downloads.
	case trailing
	/// Not in the bar.
	case hidden
}

/// The app's Settings: what the window's bar shows.
public struct SettingsView: View {
	@AppStorage(ToolbarSettings.backForwardKey) private var showsBackForward = true
	@AppStorage(ToolbarSettings.piSwitcherKey) private var piSwitcher = PiSwitcherPlace.leading

	/// The settings, read from and written to the app's user defaults.
	public init() {}

	/// A form with the toolbar's settings.
	public var body: some View {
		Form {
			Section {
				Toggle(LocalizedStringResource("Show Back and Forward", bundle: #bundle), isOn: $showsBackForward)
				Picker(LocalizedStringResource("Pi switcher", bundle: #bundle), selection: $piSwitcher) {
					Text("Left", bundle: #bundle).tag(PiSwitcherPlace.leading)
					Text("Right", bundle: #bundle).tag(PiSwitcherPlace.trailing)
					Text("Hidden", bundle: #bundle).tag(PiSwitcherPlace.hidden)
				}
			} header: {
				Text("Toolbar", bundle: #bundle)
			} footer: {
				Text(
					"When hidden, use the History menu to go back and forward, and the Dock or menu bar icon to switch Pis.",
					bundle: #bundle)
			}
		}
		.formStyle(.grouped)
		.frame(width: 420)
		.fixedSize(horizontal: false, vertical: true)
	}
}
