From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 14:36:06 +0000
Message-ID: <39981.c401056904@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401056904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39981&attempt_id=40189b77-0d0b-4833-b246-27e43beb8adf)

Attempted: sage.lib

Partial log (click to expand)
```
100  1340  100  1340    0     0   1413      0 --:--:-- --:--:-- --:--:--  1413
building '/nix/store/c1614jmjiipk1aaswckmjwxhlsrchg3c-zero_division_error_formatting.patch.drv'...

trying https://git.sagemath.org/sage.git/patch/?h=f79070ddd09fa0ad6b340b097bd8d690a7aa35f0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1631    0  1631    0     0   3294      0 --:--:-- --:--:-- --:--:--  3294
cannot build derivation '/nix/store/vsvv2dadn6mbdf4vzy9h4p09f59zksma-sage-src-8.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ivpj81ax61c5gvp31xj3icidsrg9bzil-python2.7-sagelib-8.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/ivpj81ax61c5gvp31xj3icidsrg9bzil-python2.7-sagelib-8.2.drv' failed
```
