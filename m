From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junkie: init at 2.8.0
Date: Fri, 15 Mar 2019 23:41:29 +0000
Message-ID: <57510.c473473838@nixpkgs.nixlore.dev>
In-Reply-To: <57510@nixpkgs.nixlore.dev>
References: <57510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57510#issuecomment-473473838
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build..

```
these derivations will be built:
  /nix/store/7p2h5w4glas3qx62grf80rd0svjmxqdg-source.drv
  /nix/store/1fqiw4zl8wm2rv4z99h61jj3v5qhmf19-junkie-2.8.0.drv
building '/nix/store/7p2h5w4glas3qx62grf80rd0svjmxqdg-source.drv'...

trying https://github.com/rixed/junkie/archive/v2.8.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   120    0   120    0     0    217      0 --:--:-- --:--:-- --:--:--   217
100 1233k    0 1233k    0     0   548k      0 --:--:--  0:00:02 --:--:--  997k
unpacking source archive /build/v2.8.0.tar.gz
hash mismatch in fixed-output derivation '/nix/store/rlyg71knykygmb5w3x4vvirl8x1jy8ik-source':
  wanted: sha256:16729cfxzvcq07vksrhgp89n7xh0z8rmyxwbm3k90kvdw3b7pdf9
  got:    sha256:0kfdjgch667gfb3qpiadd2dj3fxc7r19nr620gffb1ahca02wq31
cannot build derivation '/nix/store/1fqiw4zl8wm2rv4z99h61jj3v5qhmf19-junkie-2.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1fqiw4zl8wm2rv4z99h61jj3v5qhmf19-junkie-2.8.0.drv' failed
```
