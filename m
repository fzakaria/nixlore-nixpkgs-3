From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dar: 2.5.9 -> 2.5.14
Date: Mon, 12 Mar 2018 10:01:05 +0000
Message-ID: <35122.c372254148@nixpkgs.nixlore.dev>
In-Reply-To: <35122@nixpkgs.nixlore.dev>
References: <35122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35122#issuecomment-372254148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35122&attempt_id=53c94ce5-164b-41a3-9045-ca2680a16ac1)

Attempted: dar

Partial log (click to expand)
```
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/cluster_digital_backups.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/dar_par_test.duc: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/PN_backup-root.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/PN_backup-storage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/cdbackup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/dar_rqck.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/pause_every_n_slice.duc: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14/share/dar/samples/JH-dar-make_user_backup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-dar-2.5.14.drv-0 in /nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14...
/nix/store/gy24cbqn5hks6f926fjfwbafs4rvg4wb-dar-2.5.14
```
