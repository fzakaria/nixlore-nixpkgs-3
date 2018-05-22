From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] postfix: 3.2.5 -> 3.2.6
Date: Tue, 22 May 2018 18:38:23 +0000
Message-ID: <40913.c391097072@nixpkgs.nixlore.dev>
In-Reply-To: <40913@nixpkgs.nixlore.dev>
References: <40913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40913#issuecomment-391097072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40913&attempt_id=bc1f3a72-e8bc-47b5-9c9d-7b21dacffad9)

Attempted: postfix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec  /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/bin  /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/sbin
patching script interpreter paths in /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6...
moving /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/sbin/* to /nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6/bin
/nix/store/yywk96767ndawv0z4cfjy8dllqwvm04k-postfix-3.2.6
```
