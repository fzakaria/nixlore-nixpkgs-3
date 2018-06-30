From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 0.4.0 -> 0.7.0
Date: Sat, 30 Jun 2018 09:25:47 +0000
Message-ID: <42728.c401529350@nixpkgs.nixlore.dev>
In-Reply-To: <42728@nixpkgs.nixlore.dev>
References: <42728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42728#issuecomment-401529350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42728&attempt_id=c2161f73-d6a1-4e77-a187-7866b9df7edd)

Attempted: python27Packages.fido2, python36Packages.fido2, yubikey-manager

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0/lib  /nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0/bin
patching script interpreter paths in /nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0
checking for references to /build in /nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0...
wrapping `/nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0/bin/ykman'...
/nix/store/8dc7035syqbyg5rvf3q2lwn26d2lrsi6-python2.7-fido2-0.3.0
/nix/store/0jaasbb7l82381550d2bqggc372kkd9s-python3.6-fido2-0.3.0
/nix/store/qsm1rwc2xnfwkbjasfcdjfjc53949imv-python2.7-yubikey-manager-0.7.0
```
