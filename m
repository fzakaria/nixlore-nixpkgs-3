From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Fri, 09 Mar 2018 17:59:34 +0000
Message-ID: <36487.c371893668@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371893668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=fbec6aa2-4638-40e9-8403-976338b56c09)

Partial log (click to expand)
```
cannot build derivation '/nix/store/gvcb4wz83fp9z16kmc3rmfjnrnx9nxwx-libXrender-0.9.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7lnkap06jhc9lg31zs1bqfjmvir94jh-apple-framework-CoreText.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sly657nfv1l0msnnjpqcilx1751q99dl-apple-framework-ImageIO.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gvdk1ymcnh8d5n8nmz7j6s25wmxpsszq-apple-framework-ApplicationServices.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ws9k0vrz5nwzn7z375vig91a2gcdaz7h-apple-framework-CoreVideo.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6sz4wi06hdv1szmaijvampsi432wqplr-apple-framework-Foundation.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jsnaiww9j66da4kiw7c70bzbg6nd0ss8-apple-framework-QuartzCore.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5w6nv0c6w1kidri4z4g0zgn2ipwih9wv-apple-framework-Carbon.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/faxw3wrh71100ja4lfn6awxarn98x4is-cairo-1.14.12.drv': 11 dependencies couldn't be built
error: build of '/nix/store/faxw3wrh71100ja4lfn6awxarn98x4is-cairo-1.14.12.drv' failed
```
