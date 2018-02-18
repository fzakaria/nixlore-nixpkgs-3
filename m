From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dar: 2.5.9 -> 2.5.14
Date: Sun, 18 Feb 2018 20:48:00 +0000
Message-ID: <35122.c366546353@nixpkgs.nixlore.dev>
In-Reply-To: <35122@nixpkgs.nixlore.dev>
References: <35122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35122#issuecomment-366546353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35122&attempt_id=f4a3b7ac-f599-4623-af33-552b57f4a0a6)

Partial log (click to expand)
```
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/JH-dar-make_user_backup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/cluster_digital_backups.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/dar_par_create.duc: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/dar_par_test.duc: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/PN_backup-root.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/PN_backup-storage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/PN_ftpbackup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/dar_backups.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14/share/dar/samples/available_space.duc: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4s4h5wv6dm2qzif2y6vkllsqmcijq330-dar-2.5.14...
```
