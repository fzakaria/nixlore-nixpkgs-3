From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 11:35:23 +0000
Message-ID: <40396.c388549014@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388549014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=68e20433-d66f-45aa-8f92-b55501b43c6c)

Attempted: nspr, nss, sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/8nn6whdfxk5jslnv1z6ydvwri8hqh6zd-apple-framework-NetFS.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nw53nah3jvbihg844zwk774bjiriqngb-apple-framework-OpenDirectory.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ika32aq4vwjkrdnybcdjfllh6pdg9l34-apple-framework-CoreAudio.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6khy3mjc1b3dai8ind11yw1w92zxhh5l-apple-framework-DiskArbitration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/snq9331qq3p2xx99xs0ayjbs2h27dcpq-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/64n1qs06xck6x98jcq7zim9mb35995dh-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0bf6x63kxx7c8pr4jrx7acnc9aq166mb-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/b39zyn18gcdbcqgmhnyqfmcnclv4a2m8-nspr-4.19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/inm6zp52382b0h32xpqq4lancx6lmkk2-nss-3.36.1.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7yv64rs195gn93kwk39drw2l0fsqcaf8-sqlite-3.22.0.drv', '/nix/store/b39zyn18gcdbcqgmhnyqfmcnclv4a2m8-nspr-4.19.drv', '/nix/store/inm6zp52382b0h32xpqq4lancx6lmkk2-nss-3.36.1.drv' failed
```
