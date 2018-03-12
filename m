From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dar: 2.5.9 -> 2.5.14
Date: Mon, 12 Mar 2018 09:56:49 +0000
Message-ID: <35122.c372252884@nixpkgs.nixlore.dev>
In-Reply-To: <35122@nixpkgs.nixlore.dev>
References: <35122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35122#issuecomment-372252884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35122&attempt_id=6473d355-9286-451b-bd48-ed54c39c2478)

Attempted: dar

Partial log (click to expand)
```
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/PN_backup-root.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/dar_par_test.duc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/dar_par_create.duc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/cluster_digital_backups.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/JH-dar-make_user_backup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/dar_rqck.bash: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/pause_every_n_slice.duc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14/share/dar/samples/cdbackup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14...
/nix/store/svhaq6c6fzdp9y7k3nkb8xiqqz21rh40-dar-2.5.14
```
