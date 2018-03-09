From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.5 -> 3.3.0
Date: Fri, 09 Mar 2018 17:42:58 +0000
Message-ID: <36674.c371887425@nixpkgs.nixlore.dev>
In-Reply-To: <36674@nixpkgs.nixlore.dev>
References: <36674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36674#issuecomment-371887425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36674&attempt_id=f86dcdc6-8c7f-43ba-94e9-4fbeb74aaadc)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec  /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/bin  /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/sbin
patching script interpreter paths in /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0...
moving /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/sbin/* to /nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0/bin
/nix/store/yf40v3dlpdzfl3a4xvh962i85h0x0ld4-postfix-3.3.0
```
