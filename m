From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Sat, 28 Apr 2018 00:04:13 +0000
Message-ID: <39627.c385122462@nixpkgs.nixlore.dev>
In-Reply-To: <39627@nixpkgs.nixlore.dev>
References: <39627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627#issuecomment-385122462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39627&attempt_id=d5b59117-051c-4aae-8699-959e24896a2b)

Attempted: python35, python36

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/lib  /nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/bin
patching script interpreter paths in /nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5
/nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/sh"
/nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/sh"
/nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/sh"
/nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/91hqfj1slg9rdr0r6aka5g54yi1wjkv3-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5...
wrong ELF type
/nix/store/5nlglw11mszvhpcjddpsg7kglv4k59iw-python3-3.5.5
/nix/store/2xqrm2aaclc4539szn7i9ncz9jkhx2lf-python3-3.6.5
```
