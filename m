From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 0.14.0 -> 0.17.0 & 1.1.0 -> 1.2.1
Date: Tue, 27 Nov 2018 21:12:48 +0000
Message-ID: <51143.c442218830@nixpkgs.nixlore.dev>
In-Reply-To: <51143@nixpkgs.nixlore.dev>
References: <51143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51143#issuecomment-442218830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51143&attempt_id=660a5bf2-c728-4baf-934b-c66a91f2b358)

Attempted: spdlog

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9k3h4c548fj7dmk3fpfm583dcaspsnav-spdlog-1.2.1
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9k3h4c548fj7dmk3fpfm583dcaspsnav-spdlog-1.2.1/lib
patching script interpreter paths in /nix/store/9k3h4c548fj7dmk3fpfm583dcaspsnav-spdlog-1.2.1
checking for references to /build in /nix/store/9k3h4c548fj7dmk3fpfm583dcaspsnav-spdlog-1.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/prb5j56yhy59b9hqcskppdqhl3fqxghx-spdlog-1.2.1-doc
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/prb5j56yhy59b9hqcskppdqhl3fqxghx-spdlog-1.2.1-doc
checking for references to /build in /nix/store/prb5j56yhy59b9hqcskppdqhl3fqxghx-spdlog-1.2.1-doc...
/nix/store/9k3h4c548fj7dmk3fpfm583dcaspsnav-spdlog-1.2.1
```
