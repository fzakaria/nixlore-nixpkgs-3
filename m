From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-engines.anthy: 0.2.2 -> 0.2.3
Date: Sun, 08 Jul 2018 11:17:12 +0000
Message-ID: <43208.c403280480@nixpkgs.nixlore.dev>
In-Reply-To: <43208@nixpkgs.nixlore.dev>
References: <43208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43208#issuecomment-403280480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43208&attempt_id=33dd0b1c-85cb-49ef-a17c-34a8ece546b4)

Attempted: fcitx-engines.anthy

Partial log (click to expand)
```
copying path '/nix/store/4rxlbgc1jflls7sq0lgm3s17mvinp7h5-qt-4.8.7' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided

trying http://download.fcitx-im.org/fcitx-anthy/fcitx-anthy-0.2.3.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   185  100   185    0     0   1141      0 --:--:-- --:--:-- --:--:--  1134
100 78020  100 78020    0     0   109k      0 --:--:-- --:--:-- --:--:--  109k
cannot build derivation '/nix/store/djlbhlz2f57l8hjns4iwv1b0ilbrx44a-fcitx-anthy-0.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/djlbhlz2f57l8hjns4iwv1b0ilbrx44a-fcitx-anthy-0.2.3.drv' failed
```
