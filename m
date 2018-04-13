From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20180214 -> 20180401
Date: Fri, 13 Apr 2018 04:25:02 +0000
Message-ID: <38884.c381019013@nixpkgs.nixlore.dev>
In-Reply-To: <38884@nixpkgs.nixlore.dev>
References: <38884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38884#issuecomment-381019013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38884&attempt_id=bf868d52-0136-4292-a4d2-63253d343a4a)

Attempted: papirus-icon-theme

Partial log (click to expand)
```

trying https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/archive/20180401.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   151    0   151    0     0    803      0 --:--:-- --:--:-- --:--:--   803
100 14.7M    0 14.7M    0     0  3774k      0 --:--:--  0:00:04 --:--:-- 5015k
unpacking source archive /private/tmp/nix-build-source.drv-0/20180401.tar.gz
fixed-output derivation produced path '/nix/store/cjkhlb3a3x9hbgmqg3cz1b3r9d7wfmgm-source' with sha256 hash '1d19g5wzgxdpi7dsz4lydasvzbm1qvklvbv5707zb8y46fazwpb0' instead of the expected hash '1cbzv3igc6j05h0mq2850fwfd8sxxwixzgmhh85mc1k326rvncil'
cannot build derivation '/nix/store/cdqifsms4f1nllcvdwy1rk58s55icd1n-papirus-icon-theme-20180401.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cdqifsms4f1nllcvdwy1rk58s55icd1n-papirus-icon-theme-20180401.drv' failed
```
