From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47.1 -> 0.49.2
Date: Sun, 28 Oct 2018 21:20:05 +0000
Message-ID: <49178.c433742466@nixpkgs.nixlore.dev>
In-Reply-To: <49178@nixpkgs.nixlore.dev>
References: <49178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49178#issuecomment-433742466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49178&attempt_id=ac24ea1a-0bab-49ae-8d8a-38e983c742fa)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin
shrinking /nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin/bin/hugo
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin/bin
patching script interpreter paths in /nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin
checking for references to /build in /nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/fjsgyk61l9qchkxj0f3zwnczlsahw2bw-hugo-0.49.2-bin
```
