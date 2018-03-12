From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileFnMatch: init at 0.02
Date: Mon, 12 Mar 2018 12:01:53 +0000
Message-ID: <36858.c372286616@nixpkgs.nixlore.dev>
In-Reply-To: <36858@nixpkgs.nixlore.dev>
References: <36858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36858#issuecomment-372286616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36858&attempt_id=a7f06e60-fd9b-4930-b8b7-f57e3383b973)

Attempted: perlPackages.FileFnMatch

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rssxgmzi2bymf73hkhn9famnlw5xjmzp-perl-File-FnMatch-0.02/lib
patching script interpreter paths in /nix/store/rssxgmzi2bymf73hkhn9famnlw5xjmzp-perl-File-FnMatch-0.02
checking for references to /build in /nix/store/rssxgmzi2bymf73hkhn9famnlw5xjmzp-perl-File-FnMatch-0.02...
shrinking RPATHs of ELF executables and libraries in /nix/store/wq9g9g8jwkiks9db6mqbmvf25l49ga3f-perl-File-FnMatch-0.02-devdoc
gzipping man pages under /nix/store/wq9g9g8jwkiks9db6mqbmvf25l49ga3f-perl-File-FnMatch-0.02-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wq9g9g8jwkiks9db6mqbmvf25l49ga3f-perl-File-FnMatch-0.02-devdoc
checking for references to /build in /nix/store/wq9g9g8jwkiks9db6mqbmvf25l49ga3f-perl-File-FnMatch-0.02-devdoc...
/nix/store/rssxgmzi2bymf73hkhn9famnlw5xjmzp-perl-File-FnMatch-0.02
```
