From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 22:26:47 +0000
Message-ID: <44471.c410481712@nixpkgs.nixlore.dev>
In-Reply-To: <44471@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#issuecomment-410481712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44471&attempt_id=ea382d28-6ba0-40a3-bb47-a677d4f2bcb0)

Attempted: libunity, appstream, scour

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3hjvb61pkivxi5nfsx1901ys06ssswyk-libunity-7.1.4
checking for references to /build in /nix/store/3hjvb61pkivxi5nfsx1901ys06ssswyk-libunity-7.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/qsd0vnc9zvvrdswmcr2p285786ypkm1z-libunity-7.1.4-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qsd0vnc9zvvrdswmcr2p285786ypkm1z-libunity-7.1.4-dev/lib
patching script interpreter paths in /nix/store/qsd0vnc9zvvrdswmcr2p285786ypkm1z-libunity-7.1.4-dev
checking for references to /build in /nix/store/qsd0vnc9zvvrdswmcr2p285786ypkm1z-libunity-7.1.4-dev...
/nix/store/3hjvb61pkivxi5nfsx1901ys06ssswyk-libunity-7.1.4
/nix/store/18dbcd0067k5sgarbqc759pw8r44hdpy-appstream-0.12.2
/nix/store/mhrsa0micm9cpccj67k06ib2bksjhx91-scour-0.37
```
