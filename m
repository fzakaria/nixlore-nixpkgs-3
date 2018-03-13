From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssr: fix build
Date: Tue, 13 Mar 2018 00:01:27 +0000
Message-ID: <36830.c372501883@nixpkgs.nixlore.dev>
In-Reply-To: <36830@nixpkgs.nixlore.dev>
References: <36830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36830#issuecomment-372501883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36830&attempt_id=e2d168ee-eb32-4138-912f-4fb3d35f91f2)

Attempted: ssr

Partial log (click to expand)
```
shrinking /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/bin/ssr-wfs
shrinking /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/bin/ssr-brs
shrinking /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/bin/ssr-binaural
gzipping man pages under /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/bin
patching script interpreter paths in /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03
/nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03/bin/ssr: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03...
/nix/store/s7saslrmx1fvl3w8z6rhqfv6zkwngs5f-soundscape-renderer-unstable-2016-11-03
```
