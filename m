From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Fri, 07 Sep 2018 12:01:13 +0000
Message-ID: <46196.c419417971@nixpkgs.nixlore.dev>
In-Reply-To: <46196@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#issuecomment-419417971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46196&attempt_id=030e411f-b39b-4bea-b70f-e69696a755fe)

Attempted: kodi

The following builds were skipped because they don't evaluate on x86_64-linux: kodiPlugins.steam-launcher

Partial log (click to expand)
```
copying path '/nix/store/l7l9j7y4haayli2qw0fs90w6j8kg4m90-bluez-5.50' from 'https://cache.nixos.org'...
copying path '/nix/store/5qykkwx1xx2zsr3vnirhvw60ahrn91iw-xf86miscproto-0.9.3' from 'https://cache.nixos.org'...
copying path '/nix/store/76xzpl5q63y2cf2xrl8q8hfh03dgsy55-cwiid-2010-02-21-git' from 'https://cache.nixos.org'...
copying path '/nix/store/x40l832fzx6xjlwczhlddcnfjaqvv0pm-libXxf86misc-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hmx9ryz40xxhf60g18mx199qcvi7b2gr-yajl-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/js6ll6kcxwcjid92zhwwsd508cvvv7rn-xdpyinfo-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v7kr9w76qfhm5h7hchvarw1k95v4b7ws-kodi-17.6' from 'https://cache.nixos.org'...
building '/nix/store/j27ma3apd2zyjdpv9najrasqmsqd6hgx-kodi-with-plugins-17.6.drv'...
created 6 symlinks in user environment
/nix/store/n90qpxp56f81k6s94hakrbndwv8c0flc-kodi-with-plugins-17.6
```
