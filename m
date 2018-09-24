From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-compute-engine: fix build
Date: Mon, 24 Sep 2018 13:42:30 +0000
Message-ID: <47267.c423978713@nixpkgs.nixlore.dev>
In-Reply-To: <47267@nixpkgs.nixlore.dev>
References: <47267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47267#issuecomment-423978713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47267&attempt_id=ee7bcade-6997-4763-86ef-90284c9e7263)

Attempted: python27Packages.google-compute-engine, python36Packages.google-compute-engine, google-compute-engine

Partial log (click to expand)
```
/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510...
wrapping `/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/google_network_daemon'...
wrapping `/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/google_metadata_script_runner'...
wrapping `/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/google_instance_setup'...
wrapping `/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/google_clock_skew_daemon'...
wrapping `/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510/bin/google_accounts_daemon'...
/nix/store/r8laj59r6331qgixm6zldkfay6i1plfc-google-compute-engine-20180510
/nix/store/wh3idmn0bj8r09qdar0mwg1p49ivsv21-google-compute-engine-20180510
/nix/store/r8laj59r6331qgixm6zldkfay6i1plfc-google-compute-engine-20180510
```
