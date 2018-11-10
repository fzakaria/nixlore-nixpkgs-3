From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180905 -> 20181011
Date: Sat, 10 Nov 2018 03:17:09 +0000
Message-ID: <50110.c437554209@nixpkgs.nixlore.dev>
In-Reply-To: <50110@nixpkgs.nixlore.dev>
References: <50110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50110#issuecomment-437554209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50110&attempt_id=61203672-a5a9-4c32-83a0-b5d1c954517b)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011
/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011...
wrapping `/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/google_metadata_script_runner'...
wrapping `/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/google_instance_setup'...
wrapping `/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/google_accounts_daemon'...
wrapping `/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/google_network_daemon'...
wrapping `/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011/bin/google_clock_skew_daemon'...
/nix/store/npr0akr6j62qnhg5yrnvw4yn2ygw73a4-google-compute-engine-20181011
```
