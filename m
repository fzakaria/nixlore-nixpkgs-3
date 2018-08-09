From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.5.0 -> 1.6.0
Date: Thu, 09 Aug 2018 22:13:25 +0000
Message-ID: <44845.c411914876@nixpkgs.nixlore.dev>
In-Reply-To: <44845@nixpkgs.nixlore.dev>
References: <44845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44845#issuecomment-411914876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44845&attempt_id=25da7729-6dc4-478c-ad97-2601ef1de4b7)

Attempted: hcloud

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin
shrinking /nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin/bin/hcloud
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin/bin
patching script interpreter paths in /nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin
checking for references to /build in /nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/dg7f4hbigqx909kkw47qv9bn6lps1yfc-hcloud-1.6.0-bin
```
