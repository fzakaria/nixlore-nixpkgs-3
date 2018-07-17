From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdcc, gputils: add gputils
Date: Tue, 17 Jul 2018 16:48:39 +0000
Message-ID: <43673.c405650431@nixpkgs.nixlore.dev>
In-Reply-To: <43673@nixpkgs.nixlore.dev>
References: <43673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43673#issuecomment-405650431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43673&attempt_id=b540fe0a-c2db-411e-84fe-480aeaed36a9)

Attempted: sdcc

Partial log (click to expand)
```
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../wcscmp.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../wcslen.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../btowc.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../wctob.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../mbsinit.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../mbrlen.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../mbrtowc.c
../../../bin/sdcc -mr2k -I./../../include -I. --std-c99 -c ../wcrtomb.c
building of '/nix/store/i7ic9qy6mb2c8w3bw9kfjlpv503fr9id-sdcc-3.7.0.drv' timed out after 3600 seconds
error: build of '/nix/store/i7ic9qy6mb2c8w3bw9kfjlpv503fr9id-sdcc-3.7.0.drv' failed
```
