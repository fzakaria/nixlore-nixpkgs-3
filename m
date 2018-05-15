From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-{ups,nwc}-health: update to release versions
Date: Tue, 15 May 2018 16:29:29 +0000
Message-ID: <40541.c389230090@nixpkgs.nixlore.dev>
In-Reply-To: <40541@nixpkgs.nixlore.dev>
References: <40541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40541#issuecomment-389230090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40541&attempt_id=2993358d-f0c2-4b54-ab8e-a8b172124f77)

Attempted: check-nwc-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_nwc_health-7.0.1.3'
make[1]: Leaving directory '/build/check_nwc_health-7.0.1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3/libexec  /nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3/bin
patching script interpreter paths in /nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3
checking for references to /build in /nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3...
/nix/store/93480iiygk1577px6r4i4nh4bdsq02x0-check_nwc_health-7.0.1.3
```
