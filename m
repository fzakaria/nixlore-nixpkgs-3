From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Thu, 28 Jun 2018 19:17:48 +0000
Message-ID: <42669.c401143911@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-401143911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=7c0fd97a-055b-4926-89c9-abda315f110d)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/20qmi4wxf2vy95mwacl0qfmjvwdj77kw-nixpkgs.xctoolchain.drv'...
building '/nix/store/79900axaq56xlzh5cyhlnvn9gw2zzy3v-xcbuild-wrapper-0.1.2-pre.drv'...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
checking for references to /build in /nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre...
/nix/store/5ib31pwkvwykhybg2rc235ha6jix4irw-xcbuild-wrapper-0.1.2-pre
```
