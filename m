From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ParsePlainConfig: init at 3.05
Date: Tue, 22 May 2018 16:41:41 +0000
Message-ID: <40624.c391059406@nixpkgs.nixlore.dev>
In-Reply-To: <40624@nixpkgs.nixlore.dev>
References: <40624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40624#issuecomment-391059406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40624&attempt_id=cc089235-c172-4943-97d9-26545e1ff602)

Attempted: perlPackages.ParsePlainConfig

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7an47rzzlm27fyxzmk5qzq5q83g4yqxc-perl-Parse-PlainConfig-3.05/lib
patching script interpreter paths in /nix/store/7an47rzzlm27fyxzmk5qzq5q83g4yqxc-perl-Parse-PlainConfig-3.05
checking for references to /build in /nix/store/7an47rzzlm27fyxzmk5qzq5q83g4yqxc-perl-Parse-PlainConfig-3.05...
shrinking RPATHs of ELF executables and libraries in /nix/store/hgnbj5lbif846z1mv116xlmny6ylrj8p-perl-Parse-PlainConfig-3.05-devdoc
gzipping man pages under /nix/store/hgnbj5lbif846z1mv116xlmny6ylrj8p-perl-Parse-PlainConfig-3.05-devdoc/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hgnbj5lbif846z1mv116xlmny6ylrj8p-perl-Parse-PlainConfig-3.05-devdoc
checking for references to /build in /nix/store/hgnbj5lbif846z1mv116xlmny6ylrj8p-perl-Parse-PlainConfig-3.05-devdoc...
/nix/store/7an47rzzlm27fyxzmk5qzq5q83g4yqxc-perl-Parse-PlainConfig-3.05
```
