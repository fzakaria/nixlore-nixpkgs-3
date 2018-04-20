From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable language-puppet again
Date: Fri, 20 Apr 2018 15:44:18 +0000
Message-ID: <39248.c383137770@nixpkgs.nixlore.dev>
In-Reply-To: <39248@nixpkgs.nixlore.dev>
References: <39248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39248#issuecomment-383137770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39248&attempt_id=3d116a50-f4a4-4cc7-bb33-d4bd43a6da02)

Attempted: haskellPackages.language-puppet

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbqa3v4v9vapd8cv0lzrqh6wih8di2a3-language-puppet-1.3.17/lib  /nix/store/xbqa3v4v9vapd8cv0lzrqh6wih8di2a3-language-puppet-1.3.17/bin
patching script interpreter paths in /nix/store/xbqa3v4v9vapd8cv0lzrqh6wih8di2a3-language-puppet-1.3.17
checking for references to /build in /nix/store/xbqa3v4v9vapd8cv0lzrqh6wih8di2a3-language-puppet-1.3.17...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/z5zkbk6bkcisgrhwjlg2gfrfsxg550j3-language-puppet-1.3.17-data
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z5zkbk6bkcisgrhwjlg2gfrfsxg550j3-language-puppet-1.3.17-data
checking for references to /build in /nix/store/z5zkbk6bkcisgrhwjlg2gfrfsxg550j3-language-puppet-1.3.17-data...
/nix/store/xbqa3v4v9vapd8cv0lzrqh6wih8di2a3-language-puppet-1.3.17
```
