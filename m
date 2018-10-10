From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 20:50:59 +0000
Message-ID: <48173.c428727033@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428727033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=3544f8ec-5266-4867-9aae-4a4a7417a95d)

Attempted: valgrind

Partial log (click to expand)
```
cannot build derivation '/nix/store/bgyf6f185wzcd026wp688fpdzxa998jq-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/v7ha9g7vxrw51mipxsxg47mg8lsz284y-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4x4q5v337nqhd1b6x09vnkaa0i5vr9f3-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6gyhhmffxc3n3ix3x1wn4s5fqisk7c26-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9xa79rfilv70lfgpvd7rvsp5khqhh1kx-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/51z57c74fhk499pr7n6bi1ir96ihrcaq-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0pzdp7frrqjk1511pn1v8ngwrw6y4py2-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/5v0zlwy9zbff18j7lz7856rqwc3x8csc-gdb-8.1.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/5601iznvsf2imbpg2q9zssvcrf8gc2f7-valgrind-3.14.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/5601iznvsf2imbpg2q9zssvcrf8gc2f7-valgrind-3.14.0.drv' failed
```
