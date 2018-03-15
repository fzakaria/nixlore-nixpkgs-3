From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: Enable building on Darwin
Date: Thu, 15 Mar 2018 00:53:23 +0000
Message-ID: <37046.c373224063@nixpkgs.nixlore.dev>
In-Reply-To: <37046@nixpkgs.nixlore.dev>
References: <37046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37046#issuecomment-373224063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37046&attempt_id=e48c6ea6-6bd4-45ae-a64a-fddbc958ab6b)

Attempted: python.pkgs.xgboost, python3.pkgs.xgboost

Partial log (click to expand)
```
  /nix/store/097b7q6jlzsl5fa0zcvbkpcf3gnk53yw-python2.7-scipy-1.0.0
  /nix/store/la7yrs98zc1a5w1p2s64bwj8hm8lbf7k-python3.6-xgboost-0.7
  /nix/store/m3nddp2x1nw2qxi32fw6cj7rfqzwv07v-xgboost-0.7
  /nix/store/s2w80648s4pkvh2jfda30zzp1hawir9n-python2.7-xgboost-0.7
copying path '/nix/store/097b7q6jlzsl5fa0zcvbkpcf3gnk53yw-python2.7-scipy-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m3nddp2x1nw2qxi32fw6cj7rfqzwv07v-xgboost-0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/la7yrs98zc1a5w1p2s64bwj8hm8lbf7k-python3.6-xgboost-0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/s2w80648s4pkvh2jfda30zzp1hawir9n-python2.7-xgboost-0.7' from 'https://cache.nixos.org'...
/nix/store/s2w80648s4pkvh2jfda30zzp1hawir9n-python2.7-xgboost-0.7
/nix/store/la7yrs98zc1a5w1p2s64bwj8hm8lbf7k-python3.6-xgboost-0.7
```
