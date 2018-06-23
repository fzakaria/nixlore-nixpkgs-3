From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 14:24:56 +0000
Message-ID: <42122.c399682081@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-399682081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=3fb14284-ef53-4757-a10d-70682fa95910)

Attempted: guile-reader, skribilo

Partial log (click to expand)
```
copying path '/nix/store/bhrb7bvmq3ww2cdck3j77v6bmxk7va8a-texlive-combined-small-2017' from 'https://cache.nixos.org'...
building '/nix/store/k5g1qkxc3djnmaakqzhchlb8299mqyhz-skribilo-0.9.4.tar.gz.drv'...

trying http://download.savannah.nongnu.org/releases/skribilo/skribilo-0.9.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1551k  100 1551k    0     0  3108k      0 --:--:-- --:--:-- --:--:-- 3108k
cannot build derivation '/nix/store/b23y8zpxwf10g3qc9hpdcavdcn1hlkdi-skribilo-0.9.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b23y8zpxwf10g3qc9hpdcavdcn1hlkdi-skribilo-0.9.4.drv', '/nix/store/hmr5d9l8az068jqz1pchn8pbdpw6cpbv-guile-reader-0.6.2.drv' failed
```
