From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [package request] lollypop-portal
Date: Tue, 10 Jul 2018 16:21:17 +0000
Message-ID: <43292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43292
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lollypop` music player which is already in `nixpkgs` requires [lollypop-portal](https://gitlab.gnome.org/gnumdk/lollypop-portal) for some features such as tag editing. I am not sure if it is even intended to be run without `lollypop-portal` as the README states “For packagers: You need to provide https://gitlab.gnome.org/gnumdk/lollypop-portal”. Archlinux just packages them together while Ubuntu seems to have separate packages but `lollypop` has a hard dependency on `lollypop-portal`.

I sadly don’t have any experience packaging python applications and couldn’t get it to work properly, so I am opening this request. CC @worldofpeace who packaged `lollypop` for nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43292
