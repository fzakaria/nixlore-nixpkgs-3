From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skype with pulseaudio has no sound
Date: Mon, 29 Jul 2013 08:43:38 +0000
Message-ID: <788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/788
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to work; in nixpkgs 2e57a16 it doesn't work, with pulseaudio. It either produces noise, or no sound at all.

pavucontrol 2.0 doesn't show the skype stream.

Disabling 'pulseaudio' in the nixpkgs skype parameter, it also does not work here.

Disabling QT_PLUGIN_PATH, and other PLUGIN paths, doesn't improve anything.

In a system with 'hardware.pulseaudio' disabled, the default nixpkgs skype works fine (with a crash at exit, mentioned in #788.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/788
