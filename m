From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.lua-mode fails to build
Date: Sat, 28 Dec 2019 03:50:21 +0000
Message-ID: <71948.c569382093@nixpkgs.nixlore.dev>
In-Reply-To: <71948@nixpkgs.nixlore.dev>
References: <71948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71948#issuecomment-569382093
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing again on latest master:

```
trying https://github.com/immerrr/lua-mode/archive/52cc3e465a2d35dbcbad8a87fd5fe548840f5822.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   158    0   158    0     0    312      0 --:--:-- --:--:-- --:--:--   312
100 36111    0 36111    0     0  23207      0 --:--:--  0:00:01 --:--:-- 42533
unpacking source archive /build/52cc3e465a2d35dbcbad8a87fd5fe548840f5822.tar.gz
hash mismatch in fixed-output derivation '/nix/store/lj9l6grfbh1d5pxs1kccbnsk6snmb4q4-source':
  wanted: sha256:1iw0z6dxd1nwjmlgy800xd2pgv40f798j831ca1hh3pbai5f84zm
  got:    sha256:0vbg0p1607xgv1k1h7avzi5axi3yar1nk26j7w9xy2i8cdfap0y0
```

There seems to be something uniquely unstable about lua-mode.
