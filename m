From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python pylama update
Date: Sat, 13 Oct 2018 08:18:24 +0000
Message-ID: <47895.c429521710@nixpkgs.nixlore.dev>
In-Reply-To: <47895@nixpkgs.nixlore.dev>
References: <47895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47895#issuecomment-429521710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47895&attempt_id=aac54776-d1d9-4749-a953-fcfb4a8e4743)

Attempted: python3Packages.eradicate, python3Packages.pylama

Partial log (click to expand)
```
/build/pylama-7.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5/lib  /nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5/bin
patching script interpreter paths in /nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5
checking for references to /build in /nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5...
wrapping `/nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5/bin/pylama'...
/nix/store/can5f7i1r9id7yv18xi706fgqmlazywm-python3.6-eradicate-0.2.1
/nix/store/0widwxr15aqp8c3710argl973r3cg61v-python3.6-pylama-7.5.5
```
