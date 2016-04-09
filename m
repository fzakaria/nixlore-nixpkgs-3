From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.6.0 -> 1.7.0. Enable Darwin platform.
Date: Sat, 09 Apr 2016 18:43:10 +0000
Message-ID: <14408.c207829004@nixpkgs.nixlore.dev>
In-Reply-To: <14408@nixpkgs.nixlore.dev>
References: <14408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14408#issuecomment-207829004
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error when running `nox-review`

```
output path ‘/nix/store/ydslfpzcy6whfrhpgghb0ysyz9yglirz-exa-2016-03-22-fetch’ has r:sha256 hash ‘1rg4gxx8m2q47m3mzlw3g4a6351dj513k9m740r0qh63p4v8yncc’ when ‘18anwh235kzziq6z7md8f3rl2xl4l9d4ivsqw9grkb7yivd5j0jk’ was expected
cannot build derivation ‘/nix/store/zn53c436bk3wssh26m7424g42gjyar83-exa-2016-03-22.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zn53c436bk3wssh26m7424g42gjyar83-exa-2016-03-22.drv’ failed
The invocation of "nix-build -A rustPlatform.rustc -A rustfmt -A heatseeker -A racerRust -A cargo -A cfdyndns -A exa /home/zimbatm/.nox/nixpkgs" failed
```
