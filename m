From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx-engines.mozc: 2.17.2313.102.1 -> 2.18.2612.102.1 and other minor fcitx packages updates
Date: Wed, 26 Apr 2017 11:55:38 +0000
Message-ID: <25237.c297378603@nixpkgs.nixlore.dev>
In-Reply-To: <25237@nixpkgs.nixlore.dev>
References: <25237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25237#issuecomment-297378603
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed and tried gedit and got the same sort of error and condition (can't switch input method to mozc)
```
(gedit:8128): Gtk-WARNING **: GModule (/nix/store/5a65dlh0pbnyszq7y2q63ykqq84g08qz-fcitx-with-plugins-4.2.9.1/lib/gtk-3.0/3.0.0/immodules/im-fcitx.so) initialization check failed: GLib version too old (micro mismatch)
(gedit:8128): Gtk-WARNING **: Loading IM context type 'fcitx' failed
```
I'll check if I can reproduce this behavior in a vm.
