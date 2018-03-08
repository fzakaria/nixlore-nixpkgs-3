From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global: 6.5.7 -> 6.6.2
Date: Thu, 08 Mar 2018 18:24:53 +0000
Message-ID: <36547.c371577611@nixpkgs.nixlore.dev>
In-Reply-To: <36547@nixpkgs.nixlore.dev>
References: <36547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36547#issuecomment-371577611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36547&attempt_id=f54545da-9745-4b97-a8d8-dc169ebf8028)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/share/gtags/script/global-client: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/share/gtags/script/less-global: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/share/gtags/script/htags-client: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/share/gtags/script/gtags-client: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/share/gtags/script/elvis-global: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/bin/globash: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2/bin/htags-server: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-global-6.6.2.drv-0 in /nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2...
/nix/store/2flw25y597pyjl1hlnkpxm86crmps6cw-global-6.6.2
```
