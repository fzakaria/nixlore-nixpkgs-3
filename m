From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 08 Sep 2018 06:08:24 +0000
Message-ID: <45635.c419616491@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-419616491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=b1e4629c-ddab-470c-9b2b-a5c3cde607ac)

Attempted: mesa

Partial log (click to expand)
```

=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============= 406 passed, 58 skipped, 1 warnings in 11.83 seconds ==============
pytestcachePhase
cannot build derivation '/nix/store/fp2wab1s9j1pg91jznds8bayjsrq19x3-mesa-noglu-18.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fp2wab1s9j1pg91jznds8bayjsrq19x3-mesa-noglu-18.1.7.drv' failed
```
