From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.5.0 -> 18.6.0
Date: Wed, 27 Jun 2018 20:44:17 +0000
Message-ID: <42674.c400822806@nixpkgs.nixlore.dev>
In-Reply-To: <42674@nixpkgs.nixlore.dev>
References: <42674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42674#issuecomment-400822806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42674&attempt_id=0904b9e3-0bf7-426d-87fb-a859fbe0da3b)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0/bin/smplayer
shrinking /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0/bin/simple_web_server
gzipping man pages under /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0/bin
patching script interpreter paths in /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0
checking for references to /build in /nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/9qa6s45c82jpkwqaf32i423my6by5ynk-smplayer-18.6.0
```
