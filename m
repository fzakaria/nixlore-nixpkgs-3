From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20181011 -> 20181023
Date: Mon, 19 Nov 2018 17:26:28 +0000
Message-ID: <50751.c439974724@nixpkgs.nixlore.dev>
In-Reply-To: <50751@nixpkgs.nixlore.dev>
References: <50751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50751#issuecomment-439974724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50751&attempt_id=15b79853-a73b-4a53-8e78-7c5815c07214)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023
/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023...
wrapping `/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/google_network_daemon'...
wrapping `/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/google_metadata_script_runner'...
wrapping `/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/google_accounts_daemon'...
wrapping `/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/google_clock_skew_daemon'...
wrapping `/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023/bin/google_instance_setup'...
/nix/store/3m8g1khw2sdacsr2kahn6ik40k7vdb3z-google-compute-engine-20181023
```
