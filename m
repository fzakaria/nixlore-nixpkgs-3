From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.32.1 -> 0.33.0
Date: Sat, 07 Mar 2020 05:16:48 +0000
Message-ID: <81946.r370723761@nixpkgs.nixlore.dev>
In-Reply-To: <81946@nixpkgs.nixlore.dev>
References: <81946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81946#pullrequestreview-370723761
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build on NixOS 19.09, here is the error:

```bash
[6 built (1 failed), 49 copied (1088.9 MiB), 199.6 MiB DL]
error: build of '/nix/store/zdc3cx6ygfrhlz71ap1cd4zd3b6d7s50-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81946
1 package marked as broken and skipped:
icr

7 package failed to build:
ameba crystal crystal2nix gitAndTools.thicket mint scry shards

[0.0 MiB DL]
error: build log of '/nix/store/dm3cswmmn56j764sjm04irzhvvry2hxz-ameba-0.11.0.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/rgqjqcgin7hfwq1qvsxjl7c73li4md8g-crystal2nix-unstable-2018-07-31.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/a7k47iczax4g2l94z1ifnk910pl5h67x-thicket-0.1.3.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/6qh1kxh8i0nadw14v16ay2mgsi8zvn06-mint-0.7.1.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/c1rm3i3ikka7jhdp52k18ksx4xzd921m-scry-0.8.1.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/sgljhw4wk6z75jbs38jlb1y7bpfm0ib7-shards-0.9.0.drv' is not available
```
