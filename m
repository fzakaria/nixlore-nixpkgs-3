From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-desktop-base: init at 2018.7.23
Date: Tue, 16 Oct 2018 11:24:03 +0000
Message-ID: <48552.c430200700@nixpkgs.nixlore.dev>
In-Reply-To: <48552@nixpkgs.nixlore.dev>
References: <48552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48552#issuecomment-430200700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48552&attempt_id=b755e7f6-9d98-4684-aec1-65ff01ff4e39)

Attempted: deepin.deepin-desktop-base

Partial log (click to expand)
```
echo "15.5,Panda,panda,2017-11-15" >> /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
echo "15.6,Panda,panda,2018-06-15" >> /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
echo "15.7,Panda,panda,2018-08-15" >> /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23/share/distro-info/deepin.csv
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23/lib
patching script interpreter paths in /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23
checking for references to /build in /nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23...
/nix/store/6sgfdgjkc82iagb1myv34wqbcfac544s-deepin-desktop-base-2018.7.23
```
