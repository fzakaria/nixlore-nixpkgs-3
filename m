From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Tue, 27 Nov 2018 05:44:22 +0000
Message-ID: <50900.c441928489@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441928489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=77d60f1e-e59d-483d-91f2-8224f9416521)

Attempted: snakemake

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/63bkf98md0pkjmj6sh0jpi4kdbjadpjr-python3.7-requests-2.19.1
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/63bkf98md0pkjmj6sh0jpi4kdbjadpjr-python3.7-requests-2.19.1/lib
patching script interpreter paths in /nix/store/63bkf98md0pkjmj6sh0jpi4kdbjadpjr-python3.7-requests-2.19.1
checking for references to /build in /nix/store/63bkf98md0pkjmj6sh0jpi4kdbjadpjr-python3.7-requests-2.19.1...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
pytestcachePhase
cannot build derivation '/nix/store/ghg0c3xdpkx1f0jb2j2rhq3n9b61sjpg-python3.7-snakemake-5.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ghg0c3xdpkx1f0jb2j2rhq3n9b61sjpg-python3.7-snakemake-5.2.2.drv' failed
```
