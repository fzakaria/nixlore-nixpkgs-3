From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.121 -> 5.124
Date: Thu, 08 Mar 2018 15:40:24 +0000
Message-ID: <36480.c371525214@nixpkgs.nixlore.dev>
In-Reply-To: <36480@nixpkgs.nixlore.dev>
References: <36480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36480#issuecomment-371525214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36480&attempt_id=bed3f4cd-1e88-4fa9-be76-c0c175ed87ce)

Partial log (click to expand)
```
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/menu: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/apport: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/custom: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/network: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/trash: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/entropy: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/uptime: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/rcs_cost: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124/lib/byobu/memory: interpreter directive changed from "/bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
checking for references to /tmp/nix-build-byobu-5.124.drv-0 in /nix/store/5vgygd2nxww9higxqnqy2cpjkpvi3jck-byobu-5.124...
```
