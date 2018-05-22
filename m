From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ParsePlainConfig: init at 3.05
Date: Tue, 22 May 2018 16:41:42 +0000
Message-ID: <40624.c391059413@nixpkgs.nixlore.dev>
In-Reply-To: <40624@nixpkgs.nixlore.dev>
References: <40624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40624#issuecomment-391059413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40624&attempt_id=40057b5a-cf53-41b7-8b61-50bf96769819)

Attempted: perlPackages.ParsePlainConfig

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4kpda66xjyfxnxnia13gsga0kxl6g6j-perl-Parse-PlainConfig-3.05/lib
patching script interpreter paths in /nix/store/i4kpda66xjyfxnxnia13gsga0kxl6g6j-perl-Parse-PlainConfig-3.05
checking for references to /build in /nix/store/i4kpda66xjyfxnxnia13gsga0kxl6g6j-perl-Parse-PlainConfig-3.05...
shrinking RPATHs of ELF executables and libraries in /nix/store/ya32nif9s5aq9vg1wh863xdv5699lv1l-perl-Parse-PlainConfig-3.05-devdoc
gzipping man pages under /nix/store/ya32nif9s5aq9vg1wh863xdv5699lv1l-perl-Parse-PlainConfig-3.05-devdoc/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ya32nif9s5aq9vg1wh863xdv5699lv1l-perl-Parse-PlainConfig-3.05-devdoc
checking for references to /build in /nix/store/ya32nif9s5aq9vg1wh863xdv5699lv1l-perl-Parse-PlainConfig-3.05-devdoc...
/nix/store/i4kpda66xjyfxnxnia13gsga0kxl6g6j-perl-Parse-PlainConfig-3.05
```
