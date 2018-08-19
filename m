From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PySolFC: 2.0 -> 2.6.4
Date: Sun, 19 Aug 2018 22:15:33 +0000
Message-ID: <45347.c414159779@nixpkgs.nixlore.dev>
In-Reply-To: <45347@nixpkgs.nixlore.dev>
References: <45347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45347#issuecomment-414159779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45347&attempt_id=499e96ae-936b-4daa-990e-0daa679e382e)

Attempted: pysolfc

Partial log (click to expand)
```
100 15648  100 15648    0     0  20035      0 --:--:-- --:--:-- --:--:-- 20035
100 15648  100 15648    0     0  19807      0 --:--:-- --:--:-- --:--:-- 19807
100 15649  100 15649    0     0  18049      0 --:--:-- --:--:-- --:--:-- 18049
100 15649  100 15649    0     0  17864      0 --:--:-- --:--:-- --:--:-- 17864
100  143k  100  143k    0     0   127k      0  0:00:01  0:00:01 --:--:--  127k
100  143k  100  143k    0     0   126k      0  0:00:01  0:00:01 --:--:-- 47.5M
fixed-output derivation produced path '/nix/store/fdjx0lmaybln6vrl6mazb7v9261m59vi-PySolFC-Cardsets-2.0.tar.bz2' with sha256 hash '1yk5d59wc3bch32npsbyp54a8m92878d0815viln88mgxkm5nb2f' instead of the expected hash '19vwykrj72bygli8a6krdv9kwkhc4rj5lknqcgjbgcwi04vdd263'
fixed-output derivation produced path '/nix/store/86gf56x3wxdgpgsc7i65s3xbmi2ay5ip-PySolFC-2.4.0.tar.xz' with sha256 hash '1cvmvlp3ymxs7gyrgqjqcbjmsh1gp6n37j74nd2ddy0w2pcqj7z9' instead of the expected hash '0dcc8izmlqcl7swk4gidp3bvbmjxqppriyl4c9v3vb21v09kjsa4'
cannot build derivation '/nix/store/5x3ga3lc2hpq5l9f3j7w0bh1mrr9pgr6-PySolFC-2.4.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5x3ga3lc2hpq5l9f3j7w0bh1mrr9pgr6-PySolFC-2.4.0.drv' failed
```
