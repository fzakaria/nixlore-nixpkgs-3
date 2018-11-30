From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roundcube: 1.3.7 -> 1.3.8
Date: Fri, 30 Nov 2018 13:05:11 +0000
Message-ID: <51277.c443197808@nixpkgs.nixlore.dev>
In-Reply-To: <51277@nixpkgs.nixlore.dev>
References: <51277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51277#issuecomment-443197808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51277&attempt_id=bcf21c6a-8ac0-43db-8332-24a7b0ad2795)

Attempted: roundcube

Partial log (click to expand)
```
100   624    0   624    0     0   1383      0 --:--:-- --:--:-- --:--:--  1380
100 5404k  100 5404k    0     0  3553k      0  0:00:01  0:00:01 --:--:-- 18.5M
unpacking source archive /build/roundcubemail-1.3.8-complete.tar.gz
cannot link '/nix/store/.links/1i91m3fjl58v30qny3zm306f7n6a5vxx37mpy2b9x5xgj962arq4' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/plugins/managesieve/localization/mn_MN.inc': No space left on device
cannot link '/nix/store/.links/1g0m9lb0gkkswl1nqgsj63017c18csbddiiiqjc8yvpnpblbhpqm' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/plugins/acl/localization/ku.inc': No space left on device
cannot link '/nix/store/.links/1qf8jkvhw61wwgagr3q6s3gpsb8l6mviwj8dplxq6brl3x09j27g' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/plugins/zipdownload/skins/classic/zipdownload.min.css': No space left on device
cannot link '/nix/store/.links/054x8qbjnznvc7a3qw0fwnlzdm43sbl3zca7960nvp3k18fjqw0r' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/plugins/newmail_notifier/localization/es_419.inc': No space left on device
cannot link '/nix/store/.links/0q44rk7wscw2xlj032qrvxwll2krimsp356i68js5x9s8mr5hrk7' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/plugins/archive/localization/mk_MK.inc': No space left on device
cannot link '/nix/store/.links/1sdc0gdr6kl0rfcpz5wn76hyr9mjhyq35y65k0ca1361ckc7gjbx' to '/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8/SQL/sqlite/2010100600.sql': No space left on device
/nix/store/3y2dpiqr1rj72gxvpp4gqjyflijw8jfi-roundcube-1.3.8
```
