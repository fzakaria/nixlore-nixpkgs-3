From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180510 -> 20180905
Date: Tue, 25 Sep 2018 22:31:12 +0000
Message-ID: <47372.c424523546@nixpkgs.nixlore.dev>
In-Reply-To: <47372@nixpkgs.nixlore.dev>
References: <47372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47372#issuecomment-424523546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47372&attempt_id=8428c6c7-4355-4b5e-a557-d5f071cdc7e3)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905
/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905...
wrapping `/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/google_metadata_script_runner'...
wrapping `/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/google_instance_setup'...
wrapping `/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/google_accounts_daemon'...
wrapping `/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/google_network_daemon'...
wrapping `/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905/bin/google_clock_skew_daemon'...
/nix/store/3305ljm7m7a6f1xxwszng5h8sfrkcyal-google-compute-engine-20180905
```
