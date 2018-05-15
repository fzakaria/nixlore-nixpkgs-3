From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-{ups,nwc}-health: update to release versions
Date: Tue, 15 May 2018 16:23:28 +0000
Message-ID: <40541.c389228185@nixpkgs.nixlore.dev>
In-Reply-To: <40541@nixpkgs.nixlore.dev>
References: <40541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40541#issuecomment-389228185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40541&attempt_id=02612c0d-5d2a-4750-b8db-7d85901ba146)

Attempted: check-nwc-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_nwc_health-7.0.1.3'
make[1]: Leaving directory '/build/check_nwc_health-7.0.1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3/libexec  /nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3/bin
patching script interpreter paths in /nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3
checking for references to /build in /nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3...
/nix/store/5jgy28hcf4sc45gav57dgnb2wvwxacjn-check_nwc_health-7.0.1.3
```
