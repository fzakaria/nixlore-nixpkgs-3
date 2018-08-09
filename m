From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvtools: fix build
Date: Thu, 09 Aug 2018 19:47:17 +0000
Message-ID: <44834.c411875100@nixpkgs.nixlore.dev>
In-Reply-To: <44834@nixpkgs.nixlore.dev>
References: <44834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44834#issuecomment-411875100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44834&attempt_id=228cdc9a-9251-494e-b69e-5391f3916d43)

Attempted: sysvtools

Partial log (click to expand)
```
shrinking /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/bin/utmpdump
shrinking /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/bin/mesg
shrinking /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/bin/last
gzipping man pages under /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/bin  /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/sbin
patching script interpreter paths in /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89
checking for references to /build in /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89...
moving /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/sbin/* to /nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89/bin
/nix/store/di5ipvxazihcnm9s3hkdiv3md34xbhf6-sysvtools-2.89
```
