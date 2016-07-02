From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxfce4ui_gtk3: 4.12.1 -> 4.13.0
Date: Sat, 02 Jul 2016 12:06:22 +0000
Message-ID: <16658.c230098649@nixpkgs.nixlore.dev>
In-Reply-To: <16658@nixpkgs.nixlore.dev>
References: <16658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16658#issuecomment-230098649
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Release notes for 4.13.0
- Add xfce_widget_reparent to replace the deprecated gtk_widget_reparent
- Add xfce_titled_dialog_new_with_mixed_buttons to allow for setting
  icon names, button label text and response id.
- Add xfce_gtk_menu_popup_until_mapped as a convenience function to fix
  widespread problems with popping up menus (e.g. on keyboard shortcuts)
- Add dialog UI tests for Gtk2 and Gtk3
- Fix Glade Gtk3 support
- Fix a memory leak
- Translation updates: Asturian, Basque, Bulgarian, Catalan, Croatian,
  Danish, English (Australia), Finnish, French, Galician, German, Greek,
  Hebrew, Hungarian, Icelandic, Korean, Lithuanian, Malay, Norwegian Bokmål,
  Occitan, Portuguese, Russian, Slovak, Slovenian, Spanish, Swedish
