From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 20:18:06 +0000
Message-ID: <40559.c389299467@nixpkgs.nixlore.dev>
In-Reply-To: <40559@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559#issuecomment-389299467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40559&attempt_id=8cf43ead-0d89-448d-80dd-71ab4370bf18)

Attempted: thin-provisioning-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6
shrinking /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6/sbin/pdata_tools
gzipping man pages under /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6/share/man/
strip is /nix/store/k4w0i2ja8g2xxgx46i8h5m4bzcf6g9pj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6/sbin
patching script interpreter paths in /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6
checking for references to /build in /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6...
moving /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6/sbin/* to /nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6/bin
/nix/store/8sasc92267hysgx59f1k67lk42g5vk8k-thin-provisioning-tools-0.7.6
```
