From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Mon, 17 Feb 2020 10:08:52 +0000
Message-ID: <80332.c586914705@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-586914705
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra thanks, worked with
```
  nix = {
    extraOptions = ''
      experimental-features = nix-command
    '';
  };
```

How to fix this sha256 checksumm
```
  wanted: sha256-QYGPLWhOBgFDtNgpPaRMfwnMZ21xlZQF+E5tyK/7xJI=
  got:    sha256-U4GPLWhOBgFDtNgpPaRMfwnMZ21xlZQF+E5tyK/7xJI=
```
