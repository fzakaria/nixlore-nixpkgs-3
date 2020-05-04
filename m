From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Mon, 04 May 2020 21:34:11 +0000
Message-ID: <85169.c623719729@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-623719729
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I wanted to test out Inkscape 1.0 and mechanically did a `nix-review` on this PR ^^

---

Result of `nix-review pr 85169` [1](https://github.com/Mic92/nix-review)

  10 package failed to build:
- adapta-gtk-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - arx-libertatis (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - emojione (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-documents (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - mojave-gtk-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - numix-solarized-gtk-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - plata-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - ripcord (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - twemoji-color-font (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - wpa_supplicant_gui (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)

  94 package were built:
- aesop (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - arc-icon-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - arc-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - asciidoc-full (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - asciidoc-full-with-plugins (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - bibata-cursors (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - bibata-cursors-translucent (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - bibata-extra-cursors (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - bookworm (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - btrbk (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - capitaine-cursors (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - chrome-gnome-shell (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - clevis (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - dblatexFull (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - disorderfs (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - elementary-planner (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - faba-icon-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - faba-mono-icons (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - fim (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-control-center (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-session (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-shell (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-terminal (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.gnome-tweaks (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnome3.pomodoro (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - gnomeExtensions.gsconnect (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - hashit (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - inkscape (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - luksmeta (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - mate.mate-utils (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - moka-icon-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - monitor (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - nasc (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - notejot (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - numix-cursor-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.appcenter (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-calculator (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-calendar (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-camera (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-code (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-feedback (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-files (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-greeter (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-gsettings-schemas (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-icon-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-music (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-onboarding (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-photos (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-screenshot-tool (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-session-settings (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-shortcut-overlay (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-terminal (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.elementary-videos (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.gala (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.sideload (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-a11y (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-about (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-applications (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-bluetooth (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-datetime (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-display (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-keyboard (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-mouse-touchpad (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-network (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-notifications (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-onlineaccounts (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-pantheon-shell (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-power (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-printers (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-security-privacy (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-sharing (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-plug-sound (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.switchboard-with-plugs (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-applications-menu (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-bluetooth (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-datetime (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-keyboard (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-network (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-nightlight (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-notifications (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-power (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-session (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-indicator-sound (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pantheon.wingpanel-with-indicators (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - pop-gtk-theme (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - quilter (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - regextester (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - snippetpixie (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - spice-up (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - tang (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - udiskie (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)
  - vocal (gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal)

---

From a quick glance it seems due to the removal of the `--without-gui` / `-z` CLI option.

Here are the logs of failed derivations, I hope it is useful:

https://gist.github.com/minijackson/46b4913eddd3cddecce09337179b2f62

ripcord's log is empty for some reason.

Otherwise, Inkscape seems to work great!
