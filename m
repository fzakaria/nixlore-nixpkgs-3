From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 15:05:20 +0000
Message-ID: <43219.c403293966@nixpkgs.nixlore.dev>
In-Reply-To: <43219@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#issuecomment-403293966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43219&attempt_id=a13aa387-0468-411c-ba2e-996191ed42d5)

Attempted: python2.pkgs.authres, python3.pkgs.authres

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/1qwa5psd037wiwnnwdap9p73skz7cvz0-authres-1.1.0.tar.gz.drv
  /nix/store/g2ivdz0lcs6w260y10ca08kki948q94i-python3.6-authres-1.1.0.drv
  /nix/store/nwi8cwhd1p58r5zcqanqq6iv7dfl6485-python2.7-authres-1.1.0.drv
these paths will be fetched (1.00 MiB download, 5.78 MiB unpacked):
  /nix/store/9w0kf0iw7ky3ri67nslsdnxnjr13b4yp-python2.7-bootstrapped-pip-10.0.1
copying path '/nix/store/9w0kf0iw7ky3ri67nslsdnxnjr13b4yp-python2.7-bootstrapped-pip-10.0.1' from 'https://cache.nixos.org'...
waiting for locks or build slots...
/nix/store/7wf8hq8020wby8wvnmszy9vpwxp3a306-python2.7-authres-1.1.0
/nix/store/zmxh3ndcbqknizz2cdypm5vzixjrfdz4-python3.6-authres-1.1.0
```
