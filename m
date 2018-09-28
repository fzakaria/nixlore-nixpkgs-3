From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redoflacs: init at 0.30.20150202
Date: Fri, 28 Sep 2018 15:00:23 +0000
Message-ID: <47483.c425464128@nixpkgs.nixlore.dev>
In-Reply-To: <47483@nixpkgs.nixlore.dev>
References: <47483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47483#issuecomment-425464128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47483&attempt_id=c0e82dd4-db19-40ca-a18b-89ea4fa5a27a)

Attempted: redoflacs

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202/bin
patching script interpreter paths in /nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202
/nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202/bin/redoflacs: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202...
/nix/store/5l0za2c4glrimbnayf1j16jdhz3sa9yb-redoflacs-0.30.20150202
```
