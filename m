From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: limit concurrent jobs to the maximum supported number
Date: Mon, 24 Sep 2018 16:12:29 +0000
Message-ID: <47255.c424032581@nixpkgs.nixlore.dev>
In-Reply-To: <47255@nixpkgs.nixlore.dev>
References: <47255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47255#issuecomment-424032581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47255&attempt_id=108398f7-adab-4e30-9d96-b6e0d9babad4)

Attempted: boost155, boost164, boost167

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dpb90r2m88b4np5vgwcs0y9cnw6j1pss-boost-1.64.0/lib
patching script interpreter paths in /nix/store/dpb90r2m88b4np5vgwcs0y9cnw6j1pss-boost-1.64.0
checking for references to /build in /nix/store/dpb90r2m88b4np5vgwcs0y9cnw6j1pss-boost-1.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2djdwhq9g8jv63yz238k3i7qc04k1b2z-boost-1.64.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2djdwhq9g8jv63yz238k3i7qc04k1b2z-boost-1.64.0-dev
checking for references to /build in /nix/store/2djdwhq9g8jv63yz238k3i7qc04k1b2z-boost-1.64.0-dev...
/nix/store/jg1x98kz9ihcs6cwwvyr043kykwf4ba6-boost-1.55.0
/nix/store/dpb90r2m88b4np5vgwcs0y9cnw6j1pss-boost-1.64.0
/nix/store/3l5yykp2apm5q897nhwxjxh8vfjlpvs2-boost-1.67_0
```
