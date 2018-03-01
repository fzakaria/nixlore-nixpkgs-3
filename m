From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 08:33:52 +0000
Message-ID: <36152.c369514937@nixpkgs.nixlore.dev>
In-Reply-To: <36152@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#issuecomment-369514937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36152&attempt_id=869b55ab-5e4a-4387-a903-0e950d2cf2c6)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/dump_lfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/ibrouters: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/ibnodes: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/ibstatus: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/ibhosts: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/dump_mfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0/bin/ibswitches: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-infiniband-diags-2.0.0.drv-0 in /nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0...
/nix/store/d3sk3qsazxhp28bl1qia3m2r71sqbhsn-infiniband-diags-2.0.0
```
