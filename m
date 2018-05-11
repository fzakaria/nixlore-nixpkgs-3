From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.0.0 -> 3.4.1.0
Date: Fri, 11 May 2018 15:51:25 +0000
Message-ID: <40365.c388404658@nixpkgs.nixlore.dev>
In-Reply-To: <40365@nixpkgs.nixlore.dev>
References: <40365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40365#issuecomment-388404658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40365&attempt_id=2abcd4d9-3b6a-4054-b651-97b43ecb3d2e)

Attempted: emby

Partial log (click to expand)
```
no configure script, doing nothing
building
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ni978a3cqx71mlvbsw24cmqkn8d871wl-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/ni978a3cqx71mlvbsw24cmqkn8d871wl-emby-3.4.1.0
/nix/store/ni978a3cqx71mlvbsw24cmqkn8d871wl-emby-3.4.1.0
```
