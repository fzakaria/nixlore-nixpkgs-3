From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Thu, 12 Jul 2018 02:42:23 +0000
Message-ID: <43352.c404371643@nixpkgs.nixlore.dev>
In-Reply-To: <43352@nixpkgs.nixlore.dev>
References: <43352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43352#issuecomment-404371643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43352&attempt_id=4114a4db-f2d8-4a6d-b6f5-1e9941772725)

Attempted: pkgsMusl.e2fsprogs

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/h0l7n0zvj7ipdws279yi4flbiw4kbq0c-python2.7-setuptools-39.2.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/h7lrmqqlh6434gyi8jhsmyx2lv3rqiga-linux-pam-1.3.0.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/g4ksxkkqmda4pn9sfc73qxvibr46ipcj-perl-libwww-perl-6.34.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/sa6rvs59hrbs6490am67r3pnmfp66dpp-perl-XML-Parser-2.44.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/qwa048slc1lwzc2ds1pylv21vcn9ls98-intltool-0.51.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/pjf3srib52gpfqmvqz0fpld0p6c6sfm6-gnome-doc-utils-0.20.10.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/w3sy02kkccsvp4c469aw66arhkkyiqa4-shadow-4.5.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/dnv9d83hmlp268f985h3k3ygsvj43m6f-util-linux-2.32.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/2msv0ji5bdbsz1g528hmrc6pqyljb58q-e2fsprogs-1.44.3.drv’: 7 dependencies couldn't be built
error: build of ‘/nix/store/2msv0ji5bdbsz1g528hmrc6pqyljb58q-e2fsprogs-1.44.3.drv’ failed
```
