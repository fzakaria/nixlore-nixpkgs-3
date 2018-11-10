From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.35 -> 2.4.37
Date: Sat, 10 Nov 2018 17:07:18 +0000
Message-ID: <50193.c437598961@nixpkgs.nixlore.dev>
In-Reply-To: <50193@nixpkgs.nixlore.dev>
References: <50193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50193#issuecomment-437598961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50193&attempt_id=8d3de02b-bab3-4732-9088-9f38b7c5dcaa)

Attempted: apacheHttpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/j443pdyj5anl9lkpy4mi6qxi816n1198-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/nqpm8b51cc7xmgd344wrv0jm276w5g9q-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s5v1lj1jb9hcs6l6slasg63gknvfqjm1-libarchive-3.3.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/mira60glnh2y2ckvnlz0rxp76qj69nrs-cmake-3.12.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f3p3d47qdja4j57ni74qnamdnv9k45f6-brotli-1.0.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jkd1xy44ihqippaidfs408wr49kcfhl8-cyrus-sasl-2.1.26.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/qnbsfzgg1b9a343lk48lgfijan2hm0qj-openldap-2.4.46.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/kwi40n4lpirhwsmapjc4yai52h126jb1-apr-util-1.6.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ymss0rj24xwqac4jxk3ffqiafm7mzsf4-apache-httpd-2.4.37.drv': 11 dependencies couldn't be built
error: build of '/nix/store/ymss0rj24xwqac4jxk3ffqiafm7mzsf4-apache-httpd-2.4.37.drv' failed
```
