From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Understanding systemd integration in nixos
Date: Sat, 17 Dec 2016 20:49:51 +0000
Message-ID: <21248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good afternoon :)

when i type `systemctl --version`, i receive `systemd 231`. but the last release of [our forked systemd repo](https://github.com/NixOS/systemd/releases) is `v224` - i don't understand that. Are we currently shipping the upstream version directly?

I mean, it doesn't make sense that the last systemd version on our nixos repository is **older** than what i receive via `systemctl --version`.

------------------------

Furthermoore, what are the problems regarding integrating systemd upstream version? I mean, what are the reasons why we can't ship systemd upstream version directly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21248
