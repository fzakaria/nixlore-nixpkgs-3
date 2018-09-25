From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180510 -> 20180905
Date: Tue, 25 Sep 2018 22:31:26 +0000
Message-ID: <47372.c424523602@nixpkgs.nixlore.dev>
In-Reply-To: <47372@nixpkgs.nixlore.dev>
References: <47372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47372#issuecomment-424523602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47372&attempt_id=ed4155b9-de8c-41dd-834f-56639f2e5167)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905
/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905...
wrapping `/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/google_clock_skew_daemon'...
wrapping `/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/google_network_daemon'...
wrapping `/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/google_metadata_script_runner'...
wrapping `/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/google_instance_setup'...
wrapping `/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905/bin/google_accounts_daemon'...
/nix/store/lkbnci1mjy0s6dafsxm3ay036dk7hl1m-google-compute-engine-20180905
```
