From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] procps-ng: 3.3.13 -> 3.3.14, fix source hash issue
Date: Thu, 19 Apr 2018 19:09:47 +0000
Message-ID: <39167.c382848439@nixpkgs.nixlore.dev>
In-Reply-To: <39167@nixpkgs.nixlore.dev>
References: <39167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39167#issuecomment-382848439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39167&attempt_id=77885861-3078-441f-9bf8-10e7012e4fa3)

Attempted: procps-ng

Partial log (click to expand)
```
cannot build derivation '/nix/store/gpf4nziipykrg974rhb4fhw5fl9yb6fj-xcbuild-wrapper-0.1.2-pre.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/974k7gg51sxc3pm0n0v7g4v6fmh97sa4-developer_cmds-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6m424adjyy1s8c8k6s14303872x4m5hg-libutil-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/96vajx0km5w576m5a09swspg3kgc48vp-Librpcsvc-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mi6vdlv867hizqzr1j1rria1d4k4iwn3-top-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yk7imkc2576a7sl0dm3qzcjzgzxwdvyb-system_cmds-osx-10.11.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zd6a1k04bll782g8gvi2i4diqzjc3s2h-top.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wdg5innxm3byibwqjgvrmaph0sdr7rgz-sysctl.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1xqmc92jb3xwpxf8gwwi5r42sdd323mn-procps-compat.drv': 5 dependencies couldn't be built
error: build of '/nix/store/1xqmc92jb3xwpxf8gwwi5r42sdd323mn-procps-compat.drv' failed
```
