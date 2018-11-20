From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 2.8.3 -> 2.8.5
Date: Tue, 20 Nov 2018 21:11:59 +0000
Message-ID: <50859.c440431027@nixpkgs.nixlore.dev>
In-Reply-To: <50859@nixpkgs.nixlore.dev>
References: <50859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50859#issuecomment-440431027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50859&attempt_id=59f64b6d-dd6a-466d-9ac4-ea1fb6e1c4bd)

Attempted: amass

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3vg5ksm6q1v8y9dr5l5p621qbj2jlrh-amass-unstable-2018-11-20-bin/bin
patching script interpreter paths in /nix/store/w3vg5ksm6q1v8y9dr5l5p621qbj2jlrh-amass-unstable-2018-11-20-bin
checking for references to /build in /nix/store/w3vg5ksm6q1v8y9dr5l5p621qbj2jlrh-amass-unstable-2018-11-20-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/s4x39a3cjwh83wqa3limqvrh070wp58r-amass-unstable-2018-11-20-wordlists
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s4x39a3cjwh83wqa3limqvrh070wp58r-amass-unstable-2018-11-20-wordlists
checking for references to /build in /nix/store/s4x39a3cjwh83wqa3limqvrh070wp58r-amass-unstable-2018-11-20-wordlists...
/nix/store/w3vg5ksm6q1v8y9dr5l5p621qbj2jlrh-amass-unstable-2018-11-20-bin
```
