From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 14:11:11 +0000
Message-ID: <45044.c413209890@nixpkgs.nixlore.dev>
In-Reply-To: <45044@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#issuecomment-413209890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45044&attempt_id=baa9f60f-4617-450c-8062-b7a8811f99f5)

Attempted: rivet, yoda

Partial log (click to expand)
```
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-which-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-mkhtml-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1...
/nix/store/slabvgsbld2jl0i4s6rpf6kla9a10hag-rivet-2.6.1
/nix/store/sb6dq4sya12yc2jaykar5nx6znpy6qqf-yoda-1.7.1
```
