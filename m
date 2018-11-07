From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 07 Nov 2018 08:04:17 +0000
Message-ID: <49573.c436537628@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-436537628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=0f7d54fd-c686-40f7-9d66-c025c699b9f7)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
building '/nix/store/iha2kpfj67z14pbiqn55dihl0q07xh7d-texlive-dowith-r0.32.drv'...
building '/nix/store/s3fyn262m6awpdizbdv0p4klhxzlcdcm-texlive-dsptricks-1.0.drv'...
building '/nix/store/jwj27y16gf9lh1vhn3njvvjdm7vwdi7l-texlive-dvips-2018.drv'...
building '/nix/store/30872ypdd8w418bdz5zi8lz8ma9ms9l4-texlive-eijkhout-2018.drv'...
building '/nix/store/nwqrf8ldfz1nwj6f40s2rpdjwq054ff2-texlive-enctex-2018.drv'...
building '/nix/store/g18d1qkl5as214lfc20fs4bsaz37j9s5-texlive-epigram-2018.drv'...
building '/nix/store/j3bjic66mwnh9ffz91g26b53b3xf4r1i-texlive-etex-2018.drv'...
building '/nix/store/3h3nxy6i4dcza5nn3ymanxjmmi4q754g-texlive-etex-pkg-2.7.drv'...
building '/nix/store/61gah93rwfgznwm7z71axbniiz1zdswv-texlive-euro-1.1.drv'...
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
