From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextBibTeX: fix build on Darwin
Date: Sun, 19 Aug 2018 21:58:36 +0000
Message-ID: <45327.c414158905@nixpkgs.nixlore.dev>
In-Reply-To: <45327@nixpkgs.nixlore.dev>
References: <45327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45327#issuecomment-414158905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45327&attempt_id=afa55376-f9b8-4421-b93e-654101b7c4b6)

Attempted: biber

The following builds were skipped because they don't evaluate on aarch64-linux: perlPackages.TextBibTex

Partial log (click to expand)
```
copying path '/nix/store/aaa0sxxqi9smcbg8s9rc4dmwg2nb4808-perl5.28.0-namespace-clean-0.27' from 'https://cache.nixos.org'...
copying path '/nix/store/vds6w34sr0fx3023x13ba11gfzkaw1rc-perl5.28.0-LWP-Protocol-https-6.07' from 'https://cache.nixos.org'...
copying path '/nix/store/mwiyn4cmbkmbp759s7k3ax2ypjpqy427-perl5.28.0-namespace-autoclean-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/d0c96k0a8pkfp9h908vgzn8jhlv7rhdc-perl5.28.0-DateTime-Locale-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/aq5jywkqw9n28lad2fl8bl0anclj2385-perl5.28.0-DateTime-TimeZone-2.19' from 'https://cache.nixos.org'...
copying path '/nix/store/f3647xab6y6478zazsd0z28vq004srii-perl5.28.0-DateTime-1.49' from 'https://cache.nixos.org'...
copying path '/nix/store/8jsbsdj022wnahlh2v15m99dl5cf572j-perl5.28.0-DateTime-Format-Strptime-1.75' from 'https://cache.nixos.org'...
copying path '/nix/store/yydyhbq49fgm1aaiz26mq2l303bimvy7-perl5.28.0-DateTime-Format-Builder-0.81' from 'https://cache.nixos.org'...
copying path '/nix/store/br1m2sh1z6665c6fy86n9zmnyxb73z3y-perl5.28.0-biber-2.7' from 'https://cache.nixos.org'...
/nix/store/br1m2sh1z6665c6fy86n9zmnyxb73z3y-perl5.28.0-biber-2.7
```
