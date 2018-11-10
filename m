From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180905 -> 20181011
Date: Sat, 10 Nov 2018 03:17:01 +0000
Message-ID: <50110.c437554200@nixpkgs.nixlore.dev>
In-Reply-To: <50110@nixpkgs.nixlore.dev>
References: <50110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50110#issuecomment-437554200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50110&attempt_id=43b2eaab-4ccc-41d9-9605-778a329c1d67)

Attempted: google-compute-engine

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011
/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/optimize_local_ssd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011...
wrapping `/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/google_network_daemon'...
wrapping `/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/google_metadata_script_runner'...
wrapping `/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/google_accounts_daemon'...
/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011
wrapping `/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/google_clock_skew_daemon'...
wrapping `/nix/store/6chdw0zkjb9r83a88j23klfsmzx2r1y2-google-compute-engine-20181011/bin/google_instance_setup'...
```
