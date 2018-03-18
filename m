From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tablib: fix build
Date: Sun, 18 Mar 2018 01:07:05 +0000
Message-ID: <37247.c373964800@nixpkgs.nixlore.dev>
In-Reply-To: <37247@nixpkgs.nixlore.dev>
References: <37247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37247#issuecomment-373964800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37247&attempt_id=add06d26-b3a2-44de-a1eb-95100ecc4239)

Attempted: python2.pkgs.tablib, python3.pkgs.tablib

Partial log (click to expand)
```
copying path '/nix/store/a6s07mmbq5m2hnbk8mdj424ws6c5g2d9-python3.6-lxml-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yi0qifn42qvk03mcsgslxw2b5k9siwgh-python2.7-openpyxl-2.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8xq1m9glc79ycffh0mfgfc9dyk6z3419-python3.6-odfpy-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/cai896am72mpamqnd7mk060vbxwwn9vq-python3.6-xlrd-0.9.4' from 'https://cache.nixos.org'...
copying path '/nix/store/wzv1kkmk5r5vg3ldfdr04ba52l5pfgxy-python3.6-xlwt-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7vzc731hh64hq5pq2g92w5bc5y5rkhrg-python2.7-tablib-0.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fn5nrpwsabwc04q4099whf18fvsz9ksv-python3.6-openpyxl-2.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bnx916lm0ckj4d2h390kiig2zknlqbgh-python3.6-tablib-0.12.1' from 'https://cache.nixos.org'...
/nix/store/7vzc731hh64hq5pq2g92w5bc5y5rkhrg-python2.7-tablib-0.12.1
/nix/store/bnx916lm0ckj4d2h390kiig2zknlqbgh-python3.6-tablib-0.12.1
```
