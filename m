From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 07 Nov 2018 08:04:17 +0000
Message-ID: <49573.c436537630@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-436537630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=e7912463-e276-4a9b-9eed-587059331f4b)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
building '/nix/store/jgyaw8lb59k43dl06swa1fl6j4xb0fdi-texlive-chronosys-1.2.drv'...
building '/nix/store/545llzjqyphy1sxzv7zi006db6b6p9l3-texlive-cmextra-2018.drv'...
building '/nix/store/mvb7zkzrrsfvnanqbv02qvr13s2zpdwp-texlive-courier-2018.drv'...
building '/nix/store/pfmh2rfnv0n0l7ms5rrx2i5y810fqi20-texlive-docbytex-2018.drv'...
building '/nix/store/xqqhridbp72kkaxpcpn9gdrqvdn359k9-texlive-dvipdfmx-2018.drv'...
building '/nix/store/3wvawgbhy6ykzwmxzvqfc0gj6r2v73w9-texlive-ec-1.0.drv'...
building '/nix/store/spw28nqcskxg4nl65mb6hzfbs7r4kvi0-texlive-encxvlna-1.1.drv'...
building '/nix/store/j08zmlhw12y4mk6lvvpwmbbcfc3y008f-texlive-epsf-dvipdfmx-2014.drv'...
building '/nix/store/vbhz39iph5x5kc1cvpz6f0p5hkzv7w3p-texlive-euro-ce-3.0b.drv'...
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
