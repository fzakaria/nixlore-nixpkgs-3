From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.6 -> 2.7.7
Date: Wed, 11 Jul 2018 05:18:02 +0000
Message-ID: <43320.c404047925@nixpkgs.nixlore.dev>
In-Reply-To: <43320@nixpkgs.nixlore.dev>
References: <43320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43320#issuecomment-404047925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43320&attempt_id=d0649863-0624-400b-8ff8-9719ebf2030c)

Attempted: udisks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/28hmzhsxkrxk1smpjmkammfkf5xb87ak-udisks-2.7.7-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28hmzhsxkrxk1smpjmkammfkf5xb87ak-udisks-2.7.7-dev/lib
patching script interpreter paths in /nix/store/28hmzhsxkrxk1smpjmkammfkf5xb87ak-udisks-2.7.7-dev
checking for references to /build in /nix/store/28hmzhsxkrxk1smpjmkammfkf5xb87ak-udisks-2.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1yvvzlmdbsdgvimhc8lk7rv37ymjgi57-udisks-2.7.7-devdoc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1yvvzlmdbsdgvimhc8lk7rv37ymjgi57-udisks-2.7.7-devdoc
checking for references to /build in /nix/store/1yvvzlmdbsdgvimhc8lk7rv37ymjgi57-udisks-2.7.7-devdoc...
/nix/store/5hsdby6llqda1ry2m6f2wgvkpk25nw34-udisks-2.7.7
```
