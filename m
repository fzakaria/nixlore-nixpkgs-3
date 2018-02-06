From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.2.1 -> 2.3.11
Date: Tue, 06 Feb 2018 05:38:24 +0000
Message-ID: <34650.c363316516@nixpkgs.nixlore.dev>
In-Reply-To: <34650@nixpkgs.nixlore.dev>
References: <34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34650#issuecomment-363316516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34650&attempt_id=7120b721-5bf3-4b16-9f6b-e7fa8a36a351)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11
shrinking /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11/lib/bear/libear.so
gzipping man pages under /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11/lib  /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11/bin 
patching script interpreter paths in /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11
/nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/w81d7rbysi0rmf9c47njqbxjnllqv9cq-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-bear-2.3.11.drv-0 in /nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11...
/nix/store/nxy6jql6sbm2amdp4m7w0fc9q0n11iyl-bear-2.3.11
```
