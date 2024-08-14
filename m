From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Wed, 14 Aug 2024 11:56:46 +0000
Message-ID: <57780.c2288547544@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2288547544
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo fc-cache -rfv` gives me an output like this:
```
/nix/store/r9xxq8w8dyz9vwhx533pj51pr4f05bsb-noto-fonts-cjk-sans-2.004/share/fonts/opentype/noto-cjk: skipping, looped directory detected
/nix/store/yc17v8c1dzlxcd1vm1adjvqiy30ysm12-noto-fonts-cjk-serif-2.002/share/fonts/opentype/noto-cjk: skipping, looped directory detected
/root/.cache/fontconfig: cleaning cache directory
/var/cache/fontconfig: not cleaning non-existent cache directory
/nix/store/k6jxa14bgj0i39rj4zm97d627mij4y6v-fc-cache: not cleaning unwritable cache directory
fc-cache: succeeded
```
and does not clean my fonts cache. (v is for verbose)

edit: I forgot what I did to fix it (sorry) but I figured it out
