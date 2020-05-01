From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] softmaker-office: 972 -> 974
Date: Fri, 01 May 2020 01:50:36 +0000
Message-ID: <80793.c622209878@nixpkgs.nixlore.dev>
In-Reply-To: <80793@nixpkgs.nixlore.dev>
References: <80793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80793#issuecomment-622209878
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already broken:
```
hash mismatch in fixed-output derivation '/nix/store/iwvyyv1by1xypsi8pjh1hxnqi0jx810q-softmaker-office-2018-974-amd64.tgz':
  wanted: sha256:0z1g76lhja92s25x6y0h55wmqza2d3pjbshn5b9rn2784gjgj7hn
  got:    sha256:0j6zm0cbxrcgm7glk84hvvbp4z0ys6v8bkwwhl5r7dbphyi72fw8
cannot build derivation '/nix/store/wjrs28q8jniycsd85lh8l91yfnqvl9n7-softmaker-office-974.drv': 1 dependencies couldn't be built
```
