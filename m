From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager-qt: 0.52.80 -> 0.57.86.
Date: Fri, 06 Apr 2018 10:21:14 +0000
Message-ID: <38501.c379212630@nixpkgs.nixlore.dev>
In-Reply-To: <38501@nixpkgs.nixlore.dev>
References: <38501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38501#issuecomment-379212630
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorrect checksum:

```
trying https://github.com/F1ash/qt-virt-manager/archive/ecd1612927a45c97e518ec83ad16f1a2ec158d6d.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163    0   163    0     0    358      0 --:--:-- --:--:-- --:--:--   357
100 2460k    0 2460k    0     0   792k      0 --:--:--  0:00:03 --:--:-- 1253k
unpacking source archive /build/ecd1612927a45c97e518ec83ad16f1a2ec158d6d.tar.gz
fixed-output derivation produced path '/nix/store/yqr65sq2niny1w1sqa9r3s4swfcflml2-source' with sha256 hash '05yqq20vhdf6k423xhkbk035v94ah0il4m2jdw608kd0bny9885p' instead of the expected hash '12ajc7z2sd5rdfcklxl7hpcm29zwam0ag93948w49infzrrcnk6k'
cannot build derivation '/nix/store/q05xplrk21kp8gllf2m9dg2sn0i7mqkg-virt-manager-qt-0.57.86.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q05xplrk21kp8gllf2m9dg2sn0i7mqkg-virt-manager-qt-0.57.86.drv' failed
The invocation of 'nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p virtmanager-qt' failed
Your NIX_PATH still points to the merged pull requests, so you can make attempts to fix it and rerun the command above
```
