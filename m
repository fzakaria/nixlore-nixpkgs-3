From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.memtest86 is broken
Date: Mon, 10 Feb 2014 08:26:23 +0000
Message-ID: <1722.c34608761@nixpkgs.nixlore.dev>
In-Reply-To: <1722@nixpkgs.nixlore.dev>
References: <1722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1722#issuecomment-34608761
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# nixos-rebuild dry-run --show-trace
building the system configuration...
error: while evaluating the attribute `installBootLoader' of the derivation `nixos-14.02pre39230.fe38031' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:93:5':
while evaluating the attribute `system.build.installBootLoader' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix:237:7':
while evaluating the attribute `text' of the derivation `grub-config.xml' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14':
while evaluating the attribute `extraEntries' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:135:44':
while evaluating an anonymous function at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:26:45':
while evaluating the attribute `value' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:176:9':
while evaluating the option `boot.loader.grub.extraEntries':
while evaluating `id' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/trivial.nix:9:8':
while evaluating `filterOverrides' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:247:21':
while evaluating `concatMap' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:62:18':
while evaluating `concatMap' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:62:18':
while evaluating an anonymous function at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:110:31':
while evaluating `dischargeProperties' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:217:25':
while evaluating the attribute `condition' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:280:14':
while evaluating the attribute `condition' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:280:14':
while evaluating the attribute `condition' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:280:14':
while evaluating the attribute `condition' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:280:14':
while evaluating the attribute `condition' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:280:14':
while evaluating the attribute `boot.loader.grub.memtest86' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:135:44':
while evaluating an anonymous function at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:26:45':
while evaluating `yieldConfig' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:25:29':
while evaluating `fold' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:26:19':
while evaluating `fold'' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:29:15':
while evaluating an anonymous function at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:31:20':
while evaluating `fold' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:26:19':
while evaluating `fold'' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix:29:15':
while evaluating the attribute `names' at `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:128:54':
value is a boolean while a set was expected
```
