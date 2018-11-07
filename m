From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 07 Nov 2018 08:52:41 +0000
Message-ID: <49573.c436550074@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-436550074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=01efdf88-d77c-4398-bebc-5c956a6e93ae)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:08 --:--:--     0curl: (7) Failed to connect to fastjet.fr port 80: Connection timed out
error: cannot download fastjet-3.3.2.tar.gz from any mirror
builder for '/nix/store/q00m2nn5hmkm6xdz0apcbprxpilsdm8j-fastjet-3.3.2.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0dp7ci525pbdv30glrqa5mg1bq0yjq5g-rivet-2.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1zii6q5410pwidns7kk7qxzd7vsjflhn-thepeg-2.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8jyc44mip42zb1gik1p85bmnm2xvzmr7-herwig-7.1.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/8jyc44mip42zb1gik1p85bmnm2xvzmr7-herwig-7.1.4.drv', '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv' failed
```
