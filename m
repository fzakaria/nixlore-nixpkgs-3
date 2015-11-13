From: "andrewrynhard" <andrewrynhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish shell fails to install
Date: Fri, 13 Nov 2015 18:41:26 +0000
Message-ID: <11012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11012
X-GitHub-Login: andrewrynhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday fish shell was installing. After removing nix completely and reinstalling I am getting:

```
nix-env -i fish
installing ‘fish-2.2.0’
error: Package ‘net-tools-1.60_p20120127084908’ in ‘/Users/andrewrynhard/.nixpkgs/channel/pkgs/os-specific/linux/net-tools/default.nix:20’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```

I would rather not set alloBroken, and figure out why it is not installing today.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11012
