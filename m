From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] App::St: 1.1.2 -> 1.1.4
Date: Thu, 17 May 2018 19:42:53 +0000
Message-ID: <40680.c389985845@nixpkgs.nixlore.dev>
In-Reply-To: <40680@nixpkgs.nixlore.dev>
References: <40680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40680#issuecomment-389985845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40680&attempt_id=fb1f0e6a-4d0b-42f6-9bde-14b8202e56e6)

Attempted: perlPackages.AppSt

Partial log (click to expand)
```
Moving /nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4/share/man/man3 to /nix/store/21k2b5q5mv30q7g761g6dpyxgx324clf-perl-App-St-1.1.4-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4/share/man': Directory not empty
gzipping man pages under /nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4/lib  /nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4/bin
patching script interpreter paths in /nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4
gzipping man pages under /nix/store/21k2b5q5mv30q7g761g6dpyxgx324clf-perl-App-St-1.1.4-devdoc/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/21k2b5q5mv30q7g761g6dpyxgx324clf-perl-App-St-1.1.4-devdoc
/nix/store/ki8fc9z784fb8m0m1aw373pkqj82m8m9-perl-App-St-1.1.4
```
