From: "stephenmw" <stephenmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gids not consistent between stable and unstable.
Date: Tue, 05 May 2015 03:39:46 +0000
Message-ID: <7700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7700
X-GitHub-Login: stephenmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/nixos/modules/misc/ids.nix#L204
https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/nixos/modules/misc/ids.nix#L398
https://github.com/NixOS/nixpkgs-channels/blob/nixos-14.12/nixos/modules/misc/ids.nix#L291

While doing some development, I got a merge conflict. That made me look deeper and find this.

Is it standard to change a gid to match the new uid? Does this break anything? I know that I can't upgrade to unstable without nixos failing to boot, might this be a cause?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7700
