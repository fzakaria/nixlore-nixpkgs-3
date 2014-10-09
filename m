From: "dgroenewegen" <dgroenewegen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --add accepts arguments in wrong order
Date: Thu, 09 Oct 2014 13:31:47 +0000
Message-ID: <4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4437
X-GitHub-Login: dgroenewegen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally tried to add a channel as it was shown by --list, this should probably not be allowed.

$ nix-channel --list
nixos http://nixos.org/channels/nixos-14.04

$ nix-channel --add nixos http://nixos.org/channels/nixos-14.04

$ nix-channel --list
http://nixos.org/channels/nixos-14.04 nixos
nixos http://nixos.org/channels/nixos-14.04

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4437
