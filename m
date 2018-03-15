From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 154 -> 156
Date: Thu, 15 Mar 2018 04:50:33 +0000
Message-ID: <37066.c373260098@nixpkgs.nixlore.dev>
In-Reply-To: <37066@nixpkgs.nixlore.dev>
References: <37066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37066#issuecomment-373260098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37066&attempt_id=1ee691ea-8471-4e98-a325-eb8fa068d256)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156...
moving /nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/sbin/* to /nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156/bin
/nix/store/i6chlfhl8p535w1g0h05w3jlgwxmpar2-mcelog-156
```
