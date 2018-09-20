From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg3_utils: 1.42 -> 1.44
Date: Thu, 20 Sep 2018 11:41:22 +0000
Message-ID: <46962.c423152081@nixpkgs.nixlore.dev>
In-Reply-To: <46962@nixpkgs.nixlore.dev>
References: <46962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46962#issuecomment-423152081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46962&attempt_id=a39e0520-2232-4da3-98fb-42a86bdc8881)

Attempted: sg3_utils

Partial log (click to expand)
```
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_ready: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_satl: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_temperature: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_mandat: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_stop: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_start: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/rescan-scsi-bus.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44/bin/scsi_logging_level: interpreter directive changed from " /bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44...
/nix/store/0qkar1dagj5gl7bh1w2626ygj0qnc7p5-sg3_utils-1.44
```
