From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20181011 -> 20181023
Date: Mon, 19 Nov 2018 17:26:37 +0000
Message-ID: <50751.c439974789@nixpkgs.nixlore.dev>
In-Reply-To: <50751@nixpkgs.nixlore.dev>
References: <50751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50751#issuecomment-439974789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50751&attempt_id=9f10c780-eb09-4040-a637-f2b23975d34b)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023
/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023...
wrapping `/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/google_metadata_script_runner'...
wrapping `/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/google_instance_setup'...
wrapping `/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/google_accounts_daemon'...
wrapping `/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/google_network_daemon'...
wrapping `/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023/bin/google_clock_skew_daemon'...
/nix/store/nydp2dcw7x18wf319vpc2nbib8g8a060-google-compute-engine-20181023
```
