From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Thu, 01 Nov 2018 02:30:58 +0000
Message-ID: <49573.c434910591@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-434910591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=f7f33d03-315b-413d-9462-da3c3c241657)

Attempted: fastjet, herwig

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:11 --:--:--     0curl: (7) Failed to connect to fastjet.fr port 80: Connection timed out
error: cannot download fastjet-3.3.2.tar.gz from any mirror
builder for '/nix/store/q00m2nn5hmkm6xdz0apcbprxpilsdm8j-fastjet-3.3.2.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zkh99xqzqdw78kmv61f9gdpq5h9h74pr-rivet-2.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rh0cv711zp5a3lpz9f9s6fpvr9q66b5l-thepeg-2.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ldsgagpg8ww885a5ga08br8a08931sq3-herwig-7.1.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ldsgagpg8ww885a5ga08br8a08931sq3-herwig-7.1.4.drv', '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv' failed
```
