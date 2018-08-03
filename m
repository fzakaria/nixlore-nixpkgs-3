From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.Keras: 2.2.0 -> 2.2.2
Date: Fri, 03 Aug 2018 15:35:21 +0000
Message-ID: <44390.c410291381@nixpkgs.nixlore.dev>
In-Reply-To: <44390@nixpkgs.nixlore.dev>
References: <44390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44390#issuecomment-410291381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44390&attempt_id=dde940ad-4b38-475c-adc6-68b1249d0d46)

Attempted: pythonPackages.Keras

Partial log (click to expand)
```
Requirement already satisfied: h5py in /nix/store/xzbp4k023994mxmn6h1xf1kxksh6axai-python2.7-h5py-2.8.0/lib/python2.7/site-packages (from Keras==2.2.2) (2.8.0)
Installing collected packages: Keras
Successfully installed Keras-2.2.2
/build/Keras-2.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jvcqx2qnaysq97fp0kmbx01wyw2wzl18-python2.7-Keras-2.2.2
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvcqx2qnaysq97fp0kmbx01wyw2wzl18-python2.7-Keras-2.2.2/lib
patching script interpreter paths in /nix/store/jvcqx2qnaysq97fp0kmbx01wyw2wzl18-python2.7-Keras-2.2.2
checking for references to /build in /nix/store/jvcqx2qnaysq97fp0kmbx01wyw2wzl18-python2.7-Keras-2.2.2...
```
