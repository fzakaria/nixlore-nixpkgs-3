From: "Andrei-Pozolotin" <Andrei-Pozolotin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails silently: nix-env -v -i -A nixos.oraclejdk8
Date: Sun, 15 Apr 2018 12:48:16 +0000
Message-ID: <38952.c381404026@nixpkgs.nixlore.dev>
In-Reply-To: <38952@nixpkgs.nixlore.dev>
References: <38952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38952#issuecomment-381404026
X-GitHub-Login: Andrei-Pozolotin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are right, but `nix build nixpkgs.oraclejdk8` also produces not very meaningful message:
```
### nix build nixpkgs.oraclejdk8
builder for '/nix/store/970pfvz55hblrd3vmsvi070fkz2fm18j-jdk-8u161-linux-x64.tar.gz.drv' failed to produce output path '/nix/store/56kv8h0f15x1q6i8gnc5isknx4pmgs0w-jdk-8u161-linux-x64.tar.gz'
cannot build derivation '/nix/store/drs0lgbppm10fn09zwyylxs35y808746-oraclejdk-8u161.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/drs0lgbppm10fn09zwyylxs35y808746-oraclejdk-8u161.drv' failed
```
