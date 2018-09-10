From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix.nixPath documentation needs to be better
Date: Mon, 10 Sep 2018 12:04:01 +0000
Message-ID: <46480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46480
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix.nixPath` does not specify what it considers to be valid entries. E.g.:
- are only absolute paths allowed or not?
- Can one specify `nixpkgs=<foo/nixpkgs>`?

Does order matter?

Existing documentation:
```
The default Nix expression search path, used by the Nix evaluator to look up paths enclosed in angle brackets (e.g. <nixpkgs>).

Type: list of strings

Default: [ "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs" "nixos-config=/etc/nixos/configuration.nix" "/nix/var/nix/profiles/per-user/root/channels" ]

Declared by:

<nixpkgs/nixos/modules/services/misc/nix-daemon.nix>
```
## Technical details

Applicable to all versions of NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46480
