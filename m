From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Wed, 09 May 2018 19:07:45 +0000
Message-ID: <39514.c387843807@nixpkgs.nixlore.dev>
In-Reply-To: <39514@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#issuecomment-387843807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39514&attempt_id=fdda0bea-1319-4236-bc8f-04bd2e6ec117)

Attempted: geant4.v10_0_2, geant4.v10_4_1

Partial log (click to expand)
```
shrinking /nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/lib/libG4analysis.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/lib  /nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/bin
patching script interpreter paths in /nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1
/nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/bin/geant4-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/bin/geant4.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1/share/Geant4-10.4.1/geant4make/geant4make.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1...
/nix/store/6aba07kryfcwk0pz3m2yv5fr0is998df-geant4-10.0.2
/nix/store/jwzialwhz8yxnm9123psrzk0ynyd6kyg-geant4-10.4.1
```
