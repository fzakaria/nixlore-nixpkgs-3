From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-volumed: no way to build with pulseaudio support?
Date: Sun, 26 Mar 2017 21:41:42 +0000
Message-ID: <24365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24365
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per comment in https://github.com/NixOS/nixpkgs/issues/24297#issuecomment-289305423 I was looking into why xfce4-volumed wouldn't work on my system and it appears that it currently can't be built with pulseaudio support - https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/default.nix#L71 always defaulting to gstreamer version.
Is gstreamer supposed to handle pulseaudio support, and if so how I could enable that as with the default settings it doesn't seem to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24365
