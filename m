From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: {upgrade,drop} GStreamer 0.10 dependency
Date: Fri, 04 May 2018 22:44:56 +0000
Message-ID: <39985.c386753479@nixpkgs.nixlore.dev>
In-Reply-To: <39985@nixpkgs.nixlore.dev>
References: <39985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39985#issuecomment-386753479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39985&attempt_id=7ade12c8-f896-4b4d-b07a-6a9c5cfebde0)

Attempted: baresip, libcanberra, opencv, qstopmotion

Partial log (click to expand)
```
shrinking /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/lib/baresip/modules/ice.so
shrinking /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/lib/baresip/modules/turn.so
shrinking /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/lib/baresip/modules/stun.so
shrinking /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/lib/baresip/modules/dtmfio.so
shrinking /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/bin/baresip
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/lib  /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9/bin
patching script interpreter paths in /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9
checking for references to /build in /nix/store/ji0fhjxawi5w445mrq7gdprl2499r84y-baresip-0.5.9...
[31;1merror:[0m build of '/nix/store/09zga2gisdjnmf0gms262kjg5480ib16-qstopmotion-2.3.2.drv' failed
```
