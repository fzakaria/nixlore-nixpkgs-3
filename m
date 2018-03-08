From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global: 6.5.7 -> 6.6.2
Date: Thu, 08 Mar 2018 18:25:51 +0000
Message-ID: <36547.c371577904@nixpkgs.nixlore.dev>
In-Reply-To: <36547@nixpkgs.nixlore.dev>
References: <36547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36547#issuecomment-371577904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36547&attempt_id=4fa298a4-d9d8-4985-a0b2-c15c5a25b5a9)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/bin/globash: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/bin/htags-server: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/share/gtags/script/htags-client: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/share/gtags/script/gtags-client: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/share/gtags/script/global-client: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/share/gtags/script/elvis-global: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2/share/gtags/script/less-global: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2...
/nix/store/5daimzk3i61c0py5cvpjzbr4nnn7knpd-global-6.6.2
```
