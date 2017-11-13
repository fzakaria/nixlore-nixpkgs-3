From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 13 Nov 2017 17:29:11 +0000
Message-ID: <23518.c343994246@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-343994246
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`~/.config/mimeapps.list` doesn't seem to be it (my default browser is set to Firefox (aka "nightly"):

```
$ egrep -i 'chrom|brows|web|http' mimeapps.list
x-scheme-handler/chrome=userapp-Nightly-UQEXHY.desktop;userapp-Nightly-ZSP1IY.desktop;userapp-Nightly-711TIY.desktop;userapp-Nightly-EQHGJY.desktop;userapp-Nightly-O1LXJY.desktop;userapp-Nightly-QH05JY.desktop;userapp-Nightly-CI86KY.desktop;userapp-Nightly-ODI0KY.desktop;userapp-Nightly-MD8MMY.desktop;userapp-Nightly-R0YTMY.desktop;userapp-Nightly-YGYMNY.desktop;userapp-Nightly-237PNY.desktop;userapp-Nightly-I0YGOY.desktop;userapp-Nightly-YMHPPY.desktop;userapp-Nightly-1FCVQY.desktop;userapp-Nightly-5YU9QY.desktop;userapp-Nightly-AGHWRY.desktop;userapp-Nightly-1W7LTY.desktop;userapp-Nightly-BDFOTY.desktop;userapp-Nightly-VGVZVY.desktop;userapp-Nightly-CHPMWY.desktop;userapp-Nightly-PORBWY.desktop;userapp-Nightly-TAMYWY.desktop;firefox.desktop;
x-scheme-handler/http=userapp-Nightly-UQEXHY.desktop;userapp-Nightly-ZSP1IY.desktop;userapp-Nightly-711TIY.desktop;userapp-Nightly-EQHGJY.desktop;userapp-Nightly-O1LXJY.desktop;userapp-Nightly-QH05JY.desktop;userapp-Nightly-CI86KY.desktop;userapp-Nightly-ODI0KY.desktop;userapp-Nightly-MD8MMY.desktop;userapp-Nightly-R0YTMY.desktop;userapp-Nightly-YGYMNY.desktop;userapp-Nightly-237PNY.desktop;userapp-Nightly-I0YGOY.desktop;userapp-Nightly-YMHPPY.desktop;userapp-Nightly-1FCVQY.desktop;userapp-Nightly-5YU9QY.desktop;userapp-Nightly-AGHWRY.desktop;userapp-Nightly-1W7LTY.desktop;userapp-Nightly-BDFOTY.desktop;userapp-Nightly-VGVZVY.desktop;userapp-Nightly-CHPMWY.desktop;userapp-Nightly-PORBWY.desktop;userapp-Nightly-TAMYWY.desktop;firefox.desktop;
x-scheme-handler/https=userapp-Nightly-UQEXHY.desktop;userapp-Nightly-ZSP1IY.desktop;userapp-Nightly-711TIY.desktop;userapp-Nightly-EQHGJY.desktop;userapp-Nightly-O1LXJY.desktop;userapp-Nightly-QH05JY.desktop;userapp-Nightly-CI86KY.desktop;userapp-Nightly-ODI0KY.desktop;userapp-Nightly-MD8MMY.desktop;userapp-Nightly-R0YTMY.desktop;userapp-Nightly-YGYMNY.desktop;userapp-Nightly-237PNY.desktop;userapp-Nightly-I0YGOY.desktop;userapp-Nightly-YMHPPY.desktop;userapp-Nightly-1FCVQY.desktop;userapp-Nightly-5YU9QY.desktop;userapp-Nightly-AGHWRY.desktop;userapp-Nightly-1W7LTY.desktop;userapp-Nightly-BDFOTY.desktop;userapp-Nightly-VGVZVY.desktop;userapp-Nightly-CHPMWY.desktop;userapp-Nightly-PORBWY.desktop;userapp-Nightly-TAMYWY.desktop;firefox.desktop;
x-scheme-handler/chrome=firefox.desktop
x-scheme-handler/http=firefox.desktop
x-scheme-handler/https=firefox.desktop
```
