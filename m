From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.10.1
Date: Thu, 20 Sep 2018 18:14:36 +0000
Message-ID: <47025.c423281950@nixpkgs.nixlore.dev>
In-Reply-To: <47025@nixpkgs.nixlore.dev>
References: <47025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47025#issuecomment-423281950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47025&attempt_id=61fa8cb0-db21-4074-944c-04fe66b8d3df)

Attempted: libtensorflow

Partial log (click to expand)
```
  /nix/store/r3r0s5lm2fkmbvi3ipl56msc74hi7a6r-libtensorflow-1.10.1.drv
building '/nix/store/q7rm7cc8fz797v28smd87zjsnc14hf9z-libtensorflow-cpu-darwin-x86_64-1.10.1.tar.gz.drv'...

trying https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-darwin-x86_64-1.10.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 21.5M  100 21.5M    0     0   9.9M      0  0:00:02  0:00:02 --:--:--  9.9M
fixed-output derivation produced path '/nix/store/rmr6pzsfls9k3lln9z99g68fnlyf3pc1-libtensorflow-cpu-darwin-x86_64-1.10.1.tar.gz' with sha256 hash '0qwcyf7nhj2b4wfjv6ih6cpc8vcp9galbljiji12zj7khgf44n10' instead of the expected hash '1qj0v1706w6mczycdsh38h2glyv5d25v62kdn98wxd5rw8f9v657'
cannot build derivation '/nix/store/r3r0s5lm2fkmbvi3ipl56msc74hi7a6r-libtensorflow-1.10.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r3r0s5lm2fkmbvi3ipl56msc74hi7a6r-libtensorflow-1.10.1.drv' failed
```
