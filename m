From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Tue, 28 Aug 2018 15:05:27 +0000
Message-ID: <45709.c416622042@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-416622042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=f5100732-cd42-4eca-b85a-361025b1fdc9)

Attempted: python3.pkgs.Keras, python2.pkgs.Keras

Partial log (click to expand)
```
Requirement already satisfied: six>=1.9.0 in /nix/store/xibkimbc2faad16k9rsvvssxspxajdly-python3.6-six-1.11.0/lib/python3.6/site-packages (from Keras==2.2.2) (1.11.0)
Requirement already satisfied: h5py in /nix/store/ni5bffgvfv09m248fzgadqvfrvaydyy8-python3.6-h5py-2.8.0/lib/python3.6/site-packages (from Keras==2.2.2) (2.8.0)
Requirement already satisfied: pyyaml in /nix/store/sym4r11pq4bvf4pwaj2gk1n8njisnciv-python3.6-PyYAML-3.13/lib/python3.6/site-packages (from Keras==2.2.2) (3.13)
Installing collected packages: Keras
Successfully installed Keras-2.2.2
/private/tmp/nix-build-python3.6-Keras-2.2.2.drv-0/Keras-2.2.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/00pizxvsbgjz5wp79nyyyld7wqsv8vyf-python3.6-Keras-2.2.2/lib
patching script interpreter paths in /nix/store/00pizxvsbgjz5wp79nyyyld7wqsv8vyf-python3.6-Keras-2.2.2
```
