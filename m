From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 06:11:38 +0000
Message-ID: <44669.c411297164@nixpkgs.nixlore.dev>
In-Reply-To: <44669@nixpkgs.nixlore.dev>
References: <44669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44669#issuecomment-411297164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44669&attempt_id=c2eefe58-df0f-436e-a29e-af3079c53654)

Attempted: urh

Partial log (click to expand)
```
building '/nix/store/m6hxr0msfcv01qdx8hkyidvw8bhgzl7q-source.drv'...

trying https://github.com/jopohl/urh/archive/v2.2.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   118    0   118    0     0    275      0 --:--:-- --:--:-- --:--:--   275
100 5308k    0 5308k    0     0  2288k      0 --:--:--  0:00:02 --:--:-- 5782k
unpacking source archive /build/v2.2.3.tar.gz
cannot build derivation '/nix/store/81ivdkagnmip3skdwqhdv1m33cncfg4s-urh-2.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/81ivdkagnmip3skdwqhdv1m33cncfg4s-urh-2.2.3.drv' failed
```
