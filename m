From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.0 -> 0.16.2
Date: Tue, 21 Aug 2018 20:43:52 +0000
Message-ID: <44690.c414815521@nixpkgs.nixlore.dev>
In-Reply-To: <44690@nixpkgs.nixlore.dev>
References: <44690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44690#issuecomment-414815521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44690&attempt_id=1c097bc8-2431-4eee-98b7-566d3333be9e)

Attempted: sord

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2
shrinking /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/bin/sord_validate
shrinking /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/bin/sordi
shrinking /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/lib/libsord-0.so.0.16.2
gzipping man pages under /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/share/man/
/nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip is /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip
stripping (with command /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip and flags -S) in /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/lib  /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2/bin
patching script interpreter paths in /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2
checking for references to /build in /nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2...
/nix/store/6fqfwr0jmfvnalpiyj2i2npllqm518ny-sord-0.16.2
```
