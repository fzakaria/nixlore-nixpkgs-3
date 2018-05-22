From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ParsePlainConfig: init at 3.05
Date: Tue, 22 May 2018 16:41:22 +0000
Message-ID: <40624.c391059287@nixpkgs.nixlore.dev>
In-Reply-To: <40624@nixpkgs.nixlore.dev>
References: <40624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40624#issuecomment-391059287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40624&attempt_id=b0acda49-7a5a-482b-ab7e-b792a55faae1)

Attempted: perlPackages.ParsePlainConfig

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/5vb5j4z73p2zvgr26l66fx2hkr402bwm-perl-Parse-PlainConfig-3.05/share/man/man3 to /nix/store/cag7zvm6mvayl6bqc4ch7l6s54krv60b-perl-Parse-PlainConfig-3.05-devdoc/share/man/man3
Removing empty /nix/store/5vb5j4z73p2zvgr26l66fx2hkr402bwm-perl-Parse-PlainConfig-3.05/share/man/ and (possibly) its parents
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vb5j4z73p2zvgr26l66fx2hkr402bwm-perl-Parse-PlainConfig-3.05/lib
patching script interpreter paths in /nix/store/5vb5j4z73p2zvgr26l66fx2hkr402bwm-perl-Parse-PlainConfig-3.05
gzipping man pages under /nix/store/cag7zvm6mvayl6bqc4ch7l6s54krv60b-perl-Parse-PlainConfig-3.05-devdoc/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cag7zvm6mvayl6bqc4ch7l6s54krv60b-perl-Parse-PlainConfig-3.05-devdoc
/nix/store/5vb5j4z73p2zvgr26l66fx2hkr402bwm-perl-Parse-PlainConfig-3.05
```
