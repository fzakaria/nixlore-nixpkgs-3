From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: init at 2018-05-12
Date: Thu, 12 Jul 2018 20:41:14 +0000
Message-ID: <43432.c404643728@nixpkgs.nixlore.dev>
In-Reply-To: <43432@nixpkgs.nixlore.dev>
References: <43432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43432#issuecomment-404643728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43432&attempt_id=d22860d8-2f0f-411d-b0a0-c7a7dc34b904)

Attempted: circleci-cli

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   130    0   130    0     0   1023      0 --:--:-- --:--:-- --:--:--  1023
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/xkdhz9dqxg66q8darajvqi4n20yl1fnw-source.drv' failed with exit code 1
copying path '/nix/store/i6my16syy4n8g4v142k7hj255r1bgi7v-docker-18.03.1-ce' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/gf2xx0byp7m49wm39caahdhwbc3a7yqv-circleci-cli-2018-05-12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gf2xx0byp7m49wm39caahdhwbc3a7yqv-circleci-cli-2018-05-12.drv' failed
```
