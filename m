From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-prober: 1.73 -> 1.76
Date: Fri, 09 Mar 2018 14:06:19 +0000
Message-ID: <36650.c371821180@nixpkgs.nixlore.dev>
In-Reply-To: <36650@nixpkgs.nixlore.dev>
References: <36650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36650#issuecomment-371821180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36650&attempt_id=82499ecc-b027-4ec5-bfce-1e8e64e743ae)

Partial log (click to expand)
```
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/linux-boot-probes/mounted/40grub2: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/linux-boot-probes/50mounted-tests: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/os-probes/init/10filesystems: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/os-probes/mounted/90linux-distro: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/os-probes/mounted/40lsb: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/lib/os-probes/50mounted-tests: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/bin/linux-boot-prober: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76/bin/os-prober: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76...
/nix/store/37i0nd2zd7rxsfn8qcgyay93hzmrpxgq-os-prober-1.76
```
