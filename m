From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashplayer: download link broken (404)
Date: Wed, 14 Mar 2018 00:14:48 +0000
Message-ID: <36945.c372862384@nixpkgs.nixlore.dev>
In-Reply-To: <36945@nixpkgs.nixlore.dev>
References: <36945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36945#issuecomment-372862384
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same file in chromium.

```
error: cannot download flash_player_ppapi_linux.x86_64.tar.gz from any mirror
builder for ‘/nix/store/5amdfg30b87gjv0c7qkwh5b5m3w7yicb-flash_player_ppapi_linux.x86_64.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1sz73bfa0zfhirm0k59in6q35bfklgi0-flashplayer-ppapi-28.0.0.161.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r3nak39g2q14gw39bh8wi00wck786jcf-chromium-65.0.3325.146.drv’: 1 dependencies couldn't be built
```
