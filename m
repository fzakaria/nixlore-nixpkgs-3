From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.0.0 -> 3.4.1.0
Date: Fri, 11 May 2018 15:51:44 +0000
Message-ID: <40365.c388404777@nixpkgs.nixlore.dev>
In-Reply-To: <40365@nixpkgs.nixlore.dev>
References: <40365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40365#issuecomment-388404777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40365&attempt_id=870103d9-3f1e-47b1-9e49-2dde3f856b1d)

Attempted: emby

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vpqjd5im4xkpjb6lvvs668n4df2v8mbg-emby-3.4.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpqjd5im4xkpjb6lvvs668n4df2v8mbg-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/vpqjd5im4xkpjb6lvvs668n4df2v8mbg-emby-3.4.1.0
checking for references to /build in /nix/store/vpqjd5im4xkpjb6lvvs668n4df2v8mbg-emby-3.4.1.0...
/nix/store/vpqjd5im4xkpjb6lvvs668n4df2v8mbg-emby-3.4.1.0
```
