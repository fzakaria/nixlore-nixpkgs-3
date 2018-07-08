From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-soundcloud: 2.0.2 -> 2.1.0
Date: Sun, 08 Jul 2018 04:59:50 +0000
Message-ID: <43172.c403262567@nixpkgs.nixlore.dev>
In-Reply-To: <43172@nixpkgs.nixlore.dev>
References: <43172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43172#issuecomment-403262567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43172&attempt_id=d6459025-89a6-4176-8a41-72d032d8da34)

Attempted: mopidy-soundcloud

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/3daa1fq8xqn5ndi5nmdvywcmwjsbkl49-python2.7-six-1.11.0/lib/python2.7/site-packages (from singledispatch->tornado>=3.2->Mopidy>=1.0->Mopidy-SoundCloud==2.1.0) (1.11.0)
Installing collected packages: Mopidy-SoundCloud
Successfully installed Mopidy-SoundCloud-2.1.0
/private/tmp/nix-build-mopidy-soundcloud-2.1.0.drv-0/source
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0lpc9wz2vlkc007lrvwqnhgvgdv8lr2y-mopidy-soundcloud-2.1.0/lib
patching script interpreter paths in /nix/store/0lpc9wz2vlkc007lrvwqnhgvgdv8lr2y-mopidy-soundcloud-2.1.0
/nix/store/0lpc9wz2vlkc007lrvwqnhgvgdv8lr2y-mopidy-soundcloud-2.1.0
```
