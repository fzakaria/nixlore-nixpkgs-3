From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Wed, 03 Oct 2018 09:14:10 +0000
Message-ID: <47724.c426566299@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-426566299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47724&attempt_id=34767f73-54bb-4780-b24d-b4b97231510f)

Attempted: st

Partial log (click to expand)
```
Please see the README file regarding the terminfo entry of st.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1
shrinking /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1/bin/st
gzipping man pages under /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1/bin
patching script interpreter paths in /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1
checking for references to /build in /nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1...
/nix/store/jzhh76mq4abclbz4wbmcic5vfsiln417-st-0.8.1
```
