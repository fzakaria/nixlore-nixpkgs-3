From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 158 -> 159
Date: Thu, 14 Jun 2018 10:53:12 +0000
Message-ID: <41992.c397253972@nixpkgs.nixlore.dev>
In-Reply-To: <41992@nixpkgs.nixlore.dev>
References: <41992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41992#issuecomment-397253972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41992&attempt_id=8a190316-2d48-4aee-8f23-dfc7df66b59f)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159...
moving /nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/sbin/* to /nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159/bin
/nix/store/90d8d97q1d3j3hbpzbrma3rvxnah57cr-mcelog-159
```
