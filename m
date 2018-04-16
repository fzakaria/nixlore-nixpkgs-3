From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: python-digitalocean: fix build
Date: Mon, 16 Apr 2018 05:15:26 +0000
Message-ID: <38981.c381482058@nixpkgs.nixlore.dev>
In-Reply-To: <38981@nixpkgs.nixlore.dev>
References: <38981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38981#issuecomment-381482058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38981&attempt_id=e7252c2c-cbb4-4a44-8396-433945fb5dff)

Attempted: python3.pkgs.digital-ocean

Partial log (click to expand)
```
Requirement already satisfied: chardet<3.1.0,>=3.0.2 in /nix/store/m1xlflv6vhic2949x6r3rg0k3m074pf8-python3.6-chardet-3.0.4/lib/python3.6/site-packages (from requests->python-digitalocean==1.13.2)
Requirement already satisfied: urllib3<1.23,>=1.21.1 in /nix/store/m1ap5fbd0vpyr58v7cdkqnygmffadfb5-python3.6-urllib3-1.22/lib/python3.6/site-packages (from requests->python-digitalocean==1.13.2)
Installing collected packages: python-digitalocean
Successfully installed python-digitalocean-1.13.2
/private/tmp/nix-build-python3.6-python-digitalocean-1.13.2.drv-0/python-digitalocean-1.13.2
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c8m6mjnizjmy70jw5baxwdk5n81fjkf-python3.6-python-digitalocean-1.13.2/lib
patching script interpreter paths in /nix/store/8c8m6mjnizjmy70jw5baxwdk5n81fjkf-python3.6-python-digitalocean-1.13.2
/nix/store/8c8m6mjnizjmy70jw5baxwdk5n81fjkf-python3.6-python-digitalocean-1.13.2
```
