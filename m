From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 13:58:14 +0000
Message-ID: <49455.c434311269@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434311269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=60dec44a-e3cc-4aab-866e-52e20a73bfb2)

Attempted: pkgsMusl.gcc6

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cdhqj5lxgb6jvbjip2gplmvqqsw48rp0-gcc-wrapper-6.5.0
patching script interpreter paths in /nix/store/cdhqj5lxgb6jvbjip2gplmvqqsw48rp0-gcc-wrapper-6.5.0
checking for references to /build in /nix/store/cdhqj5lxgb6jvbjip2gplmvqqsw48rp0-gcc-wrapper-6.5.0...
/nix/store/cdhqj5lxgb6jvbjip2gplmvqqsw48rp0-gcc-wrapper-6.5.0
```
