From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Mon, 12 Nov 2018 08:02:02 +0000
Message-ID: <50257.c437789528@nixpkgs.nixlore.dev>
In-Reply-To: <50257@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#issuecomment-437789528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50257&attempt_id=5d82189c-0dca-4a45-aead-3a6473696002)

Attempted: sonota

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007/bin
patching script interpreter paths in /nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007
/nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007/bin/sonota: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007...
wrapping `/nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007/bin/sonota'...
/nix/store/dds04k87ng9g8f6ramw36r4slfc6y6g8-sonota-20181007
```
