From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-engine: 20170914 -> 20180129
Date: Thu, 08 Mar 2018 21:12:52 +0000
Message-ID: <36565.c371626152@nixpkgs.nixlore.dev>
In-Reply-To: <36565@nixpkgs.nixlore.dev>
References: <36565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36565#issuecomment-371626152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36565&attempt_id=b8da3a3b-9b38-456e-a012-6e5334f865aa)

Partial log (click to expand)
```
/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_metadata_script_runner'...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_clock_skew_daemon'...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_ip_forwarding_daemon'...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_network_setup'...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_instance_setup'...
wrapping `/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129/bin/google_accounts_daemon'...
/nix/store/xrld7hz42c6zlwb605d8ri3lblxfkgj3-google-compute-engine-20180129
```
