From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 17:34:39 +0000
Message-ID: <34379.r92288588@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#pullrequestreview-92288588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34379)

Partial log (click to expand)
```
    from .profile_code import top, expected_output
ValueError: Attempted relative import in non-package


----------------------------------------------------------------------
Ran 1 test in 0.000s

FAILED (errors=1)
builder for '/nix/store/7015ww1p2d3jw6l29mmr9rz3bqbzq68m-pyprof2calltree-1.4.3.drv' failed with exit code 1
error: build of '/nix/store/7015ww1p2d3jw6l29mmr9rz3bqbzq68m-pyprof2calltree-1.4.3.drv' failed
```
