From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.8.5 -> 3.15.0
Date: Wed, 28 Feb 2018 05:23:58 +0000
Message-ID: <36092.c369125484@nixpkgs.nixlore.dev>
In-Reply-To: <36092@nixpkgs.nixlore.dev>
References: <36092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36092#issuecomment-369125484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36092&attempt_id=7e8304c7-6210-454b-8c8b-23c93c94a8d2)

Partial log (click to expand)
```
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/xliwrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-worker-3.15.0.drv-0 in /nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0...
/nix/store/r4nbmymh7w5xqig9szbc6rmw2ld2gc91-worker-3.15.0
```
