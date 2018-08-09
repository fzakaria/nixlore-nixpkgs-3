From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 17:37:16 +0000
Message-ID: <40826.c411837987@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411837987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40826&attempt_id=8a2d6a16-cf0b-47eb-991a-02b78e8d4430)

Attempted: biber

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/7l2ixqk8j4aahqb0c04rab857cr8m5fd-perl5.28.0-Package-DeprecationManager-0.17.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/sb2nkbr9dkw6dpw4hyz771jkz366rm7i-perl5.28.0-namespace-autoclean-0.28.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/pjvakppi4zyb31yswrc8y5zmizz1sjxa-perl5.28.0-DateTime-Locale-1.22.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/xp7yfcrgzwc1s4b8avw1gf1yzla7lb1r-perl5.28.0-DateTime-TimeZone-2.19.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/x426kdgn4mzdkyb3dijz06nbkxbck8pf-perl5.28.0-DateTime-1.49.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/57npad4vl0jqga9gnp1fz0zb8djz1kgw-perl5.28.0-DateTime-Calendar-Julian-0.04.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/41f12389bbdkysv97xdidaisqwvm5l1q-perl5.28.0-DateTime-Format-Strptime-1.75.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/lydcb9bpg4g0sg6z1nsrqys0vdj85ay3-perl5.28.0-DateTime-Format-Builder-0.81.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/xk75r8xnrq3wmyga0j5z4pw5zld2y4n1-perl5.28.0-biber-2.10.drv’: 46 dependencies couldn't be built
error: build of ‘/nix/store/xk75r8xnrq3wmyga0j5z4pw5zld2y4n1-perl5.28.0-biber-2.10.drv’ failed
```
