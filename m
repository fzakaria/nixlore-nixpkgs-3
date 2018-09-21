From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Fri, 21 Sep 2018 08:30:43 +0000
Message-ID: <47009.c423456817@nixpkgs.nixlore.dev>
In-Reply-To: <47009@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#issuecomment-423456817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47009&attempt_id=940c927c-706f-4832-814a-addf56d716c8)

Attempted: linuxPackages.openrazer, python3Packages.openrazer, python3Packages.openrazer-daemon

Partial log (click to expand)
```
writing manifest file 'openrazer.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/6cplla4387falgc3in7jc8diahhfpp2g-openrazer-2.3.1-4.14.71
/nix/store/mzdpxlyrahfskcq1bmnlj3r7nniqw70h-python3.6-openrazer-2.3.1
/nix/store/lj3jjd69mi26wsnjjvvjqj8p8k5nclws-openrazer_daemon-2.3.1
```
