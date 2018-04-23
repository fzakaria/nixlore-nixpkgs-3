From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-engine: 20170914 -> 20180129
Date: Mon, 23 Apr 2018 21:00:00 +0000
Message-ID: <36565.c383721122@nixpkgs.nixlore.dev>
In-Reply-To: <36565@nixpkgs.nixlore.dev>
References: <36565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36565#issuecomment-383721122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36565&attempt_id=93fdbd90-3ecb-40ed-8d3c-acd298da5c4e)

Attempted: google-compute-engine

Partial log (click to expand)
```
/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_accounts_daemon'...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_instance_setup'...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_network_setup'...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_ip_forwarding_daemon'...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_clock_skew_daemon'...
wrapping `/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129/bin/google_metadata_script_runner'...
/nix/store/0k13bmhsay701yf8n4laz8pgcb2s3db9-google-compute-engine-20180129
```
