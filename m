From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.14.6 -> 0.16.5
Date: Tue, 14 Aug 2018 18:09:24 +0000
Message-ID: <45031.c412964876@nixpkgs.nixlore.dev>
In-Reply-To: <45031@nixpkgs.nixlore.dev>
References: <45031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45031#issuecomment-412964876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45031&attempt_id=7e3c6b6e-79f6-468c-a3da-1b0562875c3b)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin
shrinking /nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin/bin/.terragrunt-wrapped
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin/bin
patching script interpreter paths in /nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin
checking for references to /build in /nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/2k2hlsni8xm9jz789jj4sdsy6aba7rfq-terragrunt-0.16.5-bin
```
