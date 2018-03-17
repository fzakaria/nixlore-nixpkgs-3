From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: 0.17.2 -> 0.17.3
Date: Sat, 17 Mar 2018 07:01:11 +0000
Message-ID: <37223.c373899538@nixpkgs.nixlore.dev>
In-Reply-To: <37223@nixpkgs.nixlore.dev>
References: <37223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37223#issuecomment-373899538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37223&attempt_id=bbc9b342-e75a-4bf6-9efd-c547707f7c67)

Attempted: mkdocs

Partial log (click to expand)
```
trying https://github.com/mkdocs/mkdocs/archive/0.17.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/y83b0n00cxyvqgdpbnnwbfgg30jmfbnd-python2.7-livereload-2.5.1' from 'https://cache.nixos.org'...
100   121    0   121    0     0    222      0 --:--:-- --:--:-- --:--:--   222
100 1787k  100 1787k    0     0   733k      0  0:00:02  0:00:02 --:--:-- 1576k
unpacking source archive /private/tmp/nix-build-source.drv-0/0.17.3.tar.gz
output path '/nix/store/g5ccxlp0mcxdr6svb3klhp8f2idgxp5d-source' has r:sha256 hash '0mqip4ph28kc24p40m2fvx01f96gs7awx9nhg4wys8ki4fdfzy11' when '15lv60gdc837zja5kn2rfp78kwyb1ckc43jg01zfzqra4qz7b6rw' was expected
cannot build derivation '/nix/store/r727q3vbz2xhld5v9ad1q4h12lqb2w4m-mkdocs-0.17.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r727q3vbz2xhld5v9ad1q4h12lqb2w4m-mkdocs-0.17.3.drv' failed
```
