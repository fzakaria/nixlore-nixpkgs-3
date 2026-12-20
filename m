From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-mail: 5.3.10 -> 5.3.11
Date: Sun, 20 Dec 2026 17:36:53 +0000
Message-ID: <604959.r6431561100@nixpkgs.nixlore.dev>
In-Reply-To: <604959@nixpkgs.nixlore.dev>
References: <604959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604959#pullrequestreview-6431561100
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

darwin hash must be updated too:

```
  error: hash mismatch in fixed-output derivation '/nix/store/85ci6cv1m7p68fxx0g84nn9yl3nvg3rx-electron-mail-5.3.11-mac-arm64.dmg.drv':
           specified: sha256-eGOpOBZ/6CSBaFFXxD0tYdhWPCTwR9n+/stsEH7vR2U=
              got:    sha256-Y/lmXoI2rIuds4/JBUiSd/XuwCWDqxeOyFgjKNNTDZs=
  error: Cannot build '/nix/store/1sw0gk5j97ymny6pppavg19dv2ij62d4-electron-mail-5.3.11.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/wwvqwvrc9yaqwd3k3i5psc2861740jc5-electron-mail-5.3.11
  1 package failed to build:
  electron-mail
```
