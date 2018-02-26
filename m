From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3blaster: Build with support for ogg vorbis
Date: Mon, 26 Feb 2018 21:08:02 +0000
Message-ID: <35683.c368650819@nixpkgs.nixlore.dev>
In-Reply-To: <35683@nixpkgs.nixlore.dev>
References: <35683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35683#issuecomment-368650819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35683&attempt_id=5485739a-89ba-4cac-9215-923cbdae4f39)

Partial log (click to expand)
```
shrinking /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/bin/splay
shrinking /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/bin/nmixer
shrinking /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/bin/mp3blaster
shrinking /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/bin/mp3tag
gzipping man pages under /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6/bin 
patching script interpreter paths in /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6
checking for references to /tmp/nix-build-mp3blaster-3.2.6.drv-0 in /nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6...
/nix/store/bndf753lsknykhfqmpv0178sk1v3lmkw-mp3blaster-3.2.6
```
