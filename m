From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Thu, 15 Nov 2018 01:20:31 +0000
Message-ID: <50377.c438880324@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-438880324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50377&attempt_id=180103cd-dc38-49de-ae53-d7cff3f136a6)

Attempted: php56, php70, php71, php72

Partial log (click to expand)
```
checking for references to /build in /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12...
moving /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/sbin/* to /nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev
checking for references to /build in /nix/store/6gdr6x0flrxiqrpkpc1sy9x1l2rak09a-php-7.2.12-dev...
/nix/store/s08ijnjanssqy4acxvxhx3ygrs1r61mp-php-5.6.38
/nix/store/g0wblwr0gw7l5h84w8mkyb1kn372zfa3-php-7.0.32
/nix/store/9qbijcg589zwplj3ccgg4d5k7zf3gc2j-php-7.1.24
/nix/store/g1h1q4axnqlgr0k8yvha4vjrcgi7v32z-php-7.2.12
```
