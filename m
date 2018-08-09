From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 16:46:06 +0000
Message-ID: <40826.c411822834@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411822834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40826&attempt_id=e8087b97-a638-4dcf-88f1-56426e1b30a1)

Attempted: biber

Partial log (click to expand)
```
cannot build derivation '/nix/store/rcc9s1nb2x6q2h2wb1z371diy4fbxmyq-perl5.28.0-XML-LibXSLT-1.96.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1ivwjz39nfkvcynlbx9rlwih8fr5nkrc-perl5.28.0-namespace-autoclean-0.28.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/szngal3851v1rgq038n4gpxd2ily293w-perl5.28.0-DateTime-Locale-1.22.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/jy3qb45f4rqx93k3dqn325avgb25av5m-perl5.28.0-DateTime-TimeZone-2.19.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/g6d0fghkfd8iaq6qchzs9z2adp1yzqb3-perl5.28.0-DateTime-1.49.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7ryi5bg7a5pa3vfpmr92x9nif1l8q0a8-perl5.28.0-DateTime-Calendar-Julian-0.04.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vv3rf9vcivmp6ga8l8al91485lbxa8k8-perl5.28.0-DateTime-Format-Strptime-1.75.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/s7kd63c5wa1bksvj2skp1kd6fyxvry4y-perl5.28.0-DateTime-Format-Builder-0.81.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/mppi6wcz546vx59crs4rn6fwr3ln69j3-perl5.28.0-biber-2.10.drv': 46 dependencies couldn't be built
error: build of '/nix/store/mppi6wcz546vx59crs4rn6fwr3ln69j3-perl5.28.0-biber-2.10.drv' failed
```
