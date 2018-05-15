From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-{ups,nwc}-health: update to release versions
Date: Tue, 15 May 2018 16:26:49 +0000
Message-ID: <40541.c389229256@nixpkgs.nixlore.dev>
In-Reply-To: <40541@nixpkgs.nixlore.dev>
References: <40541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40541#issuecomment-389229256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40541&attempt_id=870c642e-4ee9-4f56-9b64-7f22f60e473c)

Attempted: check-ups-health

The following builds were skipped because they don't evaluate on aarch64-linux: check-npc-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_ups_health-2.8.2.2'
make[1]: Leaving directory '/build/check_ups_health-2.8.2.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2/libexec  /nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2/bin
patching script interpreter paths in /nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2
checking for references to /build in /nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2...
/nix/store/8za1h34nqq6h4qc4s4pnid2rfs786rbl-check_ups_health-2.8.2.2
```
