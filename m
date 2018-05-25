From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:06:35 +0000
Message-ID: <41009.c392006414@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392006414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=6d08f72f-0817-4e61-a5e5-6654e9794bbd)

Attempted: gimp, okteta, simgrid, yuicompressor

The following builds were skipped because they don't evaluate on x86_64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
cannot build derivation '/nix/store/6wz1nn5wfpdvyvc3l1dhynh4ln0ngncd-librsvg-2.42.2.drv': 2 dependencies couldn't be built
copying path '/nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/26wb0lhlp5jg48fwlilhm3y52yy2ashw-gegl-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vb03wv4ghxp7g1irn2sff3brcxzmmlza-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqsx51fvnxw0kgvbcd3mra3ip27ybdih-libwmf-0.2.8.4.drv': 1 dependencies couldn't be built
warning: unable to download 'https://cache.nixos.org/nar/1zlisyfzldg5z72rrysbqir2rzkwhja7dpwi33jsznm5zxax4biv.nar.xz': Error in the HTTP2 framing layer (16); retrying in 256 ms
copying path '/nix/store/src1b0zhq8jsp9ypr0m6q5zhmn4zyyxn-libproxy-0.4.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xbdhm4yr1kzfn9nkvg9np4jkiiwcd0ss-glib-networking-2.56.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/i9cl866zjdvlfaiash9vxw3w6d82c2s1-gimp-2.10.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/i9cl866zjdvlfaiash9vxw3w6d82c2s1-gimp-2.10.2.drv' failed
```
