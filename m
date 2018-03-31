From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 12:36:57 +0000
Message-ID: <38028.c377690135@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377690135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38028&attempt_id=6bf585d2-e409-413b-a7db-27e7aa8bcadb)

Attempted: frescobaldi

Partial log (click to expand)
```
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2wv8f7z40qblqrn0id8xay3yj9v7cka1-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r4m2j6zvgd4ikhcq28lhv7kp6anrp39c-lilypond-2.18.2.drv': 1 dependencies couldn't be built
building of '/nix/store/f3kkww43pvqgrnz4f42yikz7sw20hd7p-qtlocation-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fjdpckq6vi0va8yi2j82nrbrza01mm2a-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6p96ayfygagh1hf19qv20l4yislh9dky-qtwebkit-5.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s90grjhlrkx31cbxs3cvczxcrzpbxybc-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/30shxnxcda68vgbapampkms9s4r1hv3v-python3.6-python-poppler-qt5-0.24.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cwjqsr28kpb7p64ry9xnappdsky2nj70-frescobaldi-3.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cwjqsr28kpb7p64ry9xnappdsky2nj70-frescobaldi-3.0.0.drv' failed
```
