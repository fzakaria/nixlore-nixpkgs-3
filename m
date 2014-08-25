From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added package for pipelight
Date: Mon, 25 Aug 2014 12:52:21 +0000
Message-ID: <3388.c53259687@nixpkgs.nixlore.dev>
In-Reply-To: <3388@nixpkgs.nixlore.dev>
References: <3388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3388#issuecomment-53259687
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wine fails to build:

```
git human-readable version is -- none --
removing `.git'...
output path `/nix/store/ryb3yj33khd9bxlcz967hh836snl2016-git-export' should have r:sha256 hash `1aqsvzg81fb0zw22sq6w6b6rfpl9ys8h4h5bjaz1zrxjs2yx1751', instead has `16z8nkr3yczam52wrkaygkhgbs9y28jbi6qjxjijwnid7l88lvgn'
killing process 6619
killing process 6604
cannot build derivation `/nix/store/2c28fhpwjskjc316j66z5hbjjg0a88an-wine-1.7.23.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/mfrnz5xz2fdqxxm0is4yd9xkg40b2ayi-pipelight-0.2.7.2.drv': 1 dependencies couldn't be built
error: build of `/nix/store/mfrnz5xz2fdqxxm0is4yd9xkg40b2ayi-pipelight-0.2.7.2.drv' failed
```
