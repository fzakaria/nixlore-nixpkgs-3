From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.14 -> 1.1.15
Date: Sun, 20 Dec 2026 01:19:49 +0000
Message-ID: <573291.r6427508599@nixpkgs.nixlore.dev>
In-Reply-To: <573291@nixpkgs.nixlore.dev>
References: <573291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573291#pullrequestreview-6427508599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220011949.7x5aCeTKQ2xYMFg_op0GtvaKydO93jp1lHcSFX35fCE@z>

Changes requested.

```
error: hash mismatch in fixed-output derivation '/nix/store/jzpxaz2blnm02jnli9sa0jfv584xivx8-source.drv':
           likely URL: (unknown)
            specified: sha256-iFYffZdOaydFeWsHktc8PVr1njxT504ToL2SVCWgPGU=
                  got: sha256-lTn5HRlS5B4h0B4vW0z1ngUGGV/BoPKhdClrQ+wsgYA=
        expected path: /nix/store/5r5b0mscxkqskp1znd1z2v9q27n9p42f-source
             got path: /nix/store/jrfmh31byz1fr1wcsmiqkp3mm98sbmz9-source
```
fixed in https://github.com/NixOS/nixpkgs/pull/604887
