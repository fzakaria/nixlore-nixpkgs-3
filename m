From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180129 -> 20180510
Date: Fri, 07 Sep 2018 04:48:24 +0000
Message-ID: <46278.c419321595@nixpkgs.nixlore.dev>
In-Reply-To: <46278@nixpkgs.nixlore.dev>
References: <46278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46278#issuecomment-419321595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46278&attempt_id=edd2e03e-54ce-4331-ba5b-dfd2538bf837)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510
/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510...
wrapping `/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/google_metadata_script_runner'...
wrapping `/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/google_instance_setup'...
wrapping `/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/google_accounts_daemon'...
wrapping `/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/google_network_daemon'...
wrapping `/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510/bin/google_clock_skew_daemon'...
/nix/store/5nsc97q7g3qdpyc6pm21mp2mlv70mg65-google-compute-engine-20180510
```
