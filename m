From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mysql-connector: 8.0.12 -> 8.0.13
Date: Fri, 26 Oct 2018 15:45:24 +0000
Message-ID: <49160.c433452878@nixpkgs.nixlore.dev>
In-Reply-To: <49160@nixpkgs.nixlore.dev>
References: <49160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49160#issuecomment-433452878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49160&attempt_id=00d66a64-e242-4377-8bb5-80871b44ff17)

Attempted: python36Packages.mysql-connector

Partial log (click to expand)
```
Installing collected packages: mysql-connector-python
Successfully installed mysql-connector-python-8.0.13
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n4a6hfgjb1lp8hnwv35gzk5z8clh8367-python3.6-mysql-connector-8.0.13
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4a6hfgjb1lp8hnwv35gzk5z8clh8367-python3.6-mysql-connector-8.0.13/lib
patching script interpreter paths in /nix/store/n4a6hfgjb1lp8hnwv35gzk5z8clh8367-python3.6-mysql-connector-8.0.13
checking for references to /build in /nix/store/n4a6hfgjb1lp8hnwv35gzk5z8clh8367-python3.6-mysql-connector-8.0.13...
/nix/store/n4a6hfgjb1lp8hnwv35gzk5z8clh8367-python3.6-mysql-connector-8.0.13
```
