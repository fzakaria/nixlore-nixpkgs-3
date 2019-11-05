From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unset unused variables in setup.sh
Date: Tue, 05 Nov 2019 21:18:17 +0000
Message-ID: <69603.c550024535@nixpkgs.nixlore.dev>
In-Reply-To: <69603@nixpkgs.nixlore.dev>
References: <69603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69603#issuecomment-550024535
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging currently fails with

```
/nix/store/ds5jk67vpshc666c1jfbi8qx90awmqj3-bootstrap-stage0-stdenv-linux/setup: line 1141: propagatedBuildDepFiles[@]: unbound variable
builder for '/nix/store/z5840d089rn4nni3l0iaybyvm98489zi-bootstrap-stage1-gcc-wrapper.drv' failed with exit code 1
```

something tells me this might be somehow related :suspicious:
