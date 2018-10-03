From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 2.10.0 -> 2.11.0
Date: Wed, 03 Oct 2018 17:39:53 +0000
Message-ID: <47783.c426729118@nixpkgs.nixlore.dev>
In-Reply-To: <47783@nixpkgs.nixlore.dev>
References: <47783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47783#issuecomment-426729118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47783&attempt_id=66e9583e-9bba-4c99-9b4d-8f4dad01f413)

Attempted: kubernetes-helm

Partial log (click to expand)
```
  /nix/store/w9c9nx7hjicfrzkxlqpqv42w3kyv8ksc-helm-2.11.0.drv
building '/nix/store/zfspd0s9mi26sziicgnnwk054fw40f9r-helm-v2.11.0-darwin-amd64.tar.gz.drv'...

trying https://kubernetes-helm.storage.googleapis.com/helm-v2.11.0-darwin-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 19.3M  100 19.3M    0     0  10.7M      0  0:00:01  0:00:01 --:--:-- 10.7M
fixed-output derivation produced path '/nix/store/kysy7axx7pnzscb25rhwj3m1rjjxps5v-helm-v2.11.0-darwin-amd64.tar.gz' with sha256 hash '03xb73769awc6dpvz86nqm9fbgp3yrw30kf5lphf76klk2ii66sm' instead of the expected hash '1l8y9i8vhibhwbn5kn5qp722q4dcx464kymlzy2bkmhiqbxnnkkw'
cannot build derivation '/nix/store/w9c9nx7hjicfrzkxlqpqv42w3kyv8ksc-helm-2.11.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w9c9nx7hjicfrzkxlqpqv42w3kyv8ksc-helm-2.11.0.drv' failed
```
