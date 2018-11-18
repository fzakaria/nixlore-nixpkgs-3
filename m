From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.3.0 -> 3.4.0
Date: Sun, 18 Nov 2018 20:22:11 +0000
Message-ID: <50605.c439722602@nixpkgs.nixlore.dev>
In-Reply-To: <50605@nixpkgs.nixlore.dev>
References: <50605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50605#issuecomment-439722602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50605&attempt_id=ce82ce2e-72ee-42ed-9d23-5120e827591b)

Attempted: python27Packages.plotly, python27Packages.cufflinks, python36Packages.cufflinks

Partial log (click to expand)
```
/build/cufflinks-0.13.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gb4x7wxznwz0rnidxyh1hl2lkkrmnisi-python3.6-cufflinks-0.13.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gb4x7wxznwz0rnidxyh1hl2lkkrmnisi-python3.6-cufflinks-0.13.0/lib
patching script interpreter paths in /nix/store/gb4x7wxznwz0rnidxyh1hl2lkkrmnisi-python3.6-cufflinks-0.13.0
checking for references to /build in /nix/store/gb4x7wxznwz0rnidxyh1hl2lkkrmnisi-python3.6-cufflinks-0.13.0...
/nix/store/kb6zmgb1p4spsvgv28w3y903ryv8478q-python2.7-plotly-3.4.0
/nix/store/dxp24hl0gpmn2v6m3ps3r9d2kd0rig41-python2.7-cufflinks-0.13.0
/nix/store/gb4x7wxznwz0rnidxyh1hl2lkkrmnisi-python3.6-cufflinks-0.13.0
```
