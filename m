From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Thu, 05 Sep 2019 12:00:09 +0000
Message-ID: <66670.c528330031@nixpkgs.nixlore.dev>
In-Reply-To: <66670@nixpkgs.nixlore.dev>
References: <66670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66670#issuecomment-528330031
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a conflict again, on the current master
```
builder for '/nix/store/3nf2kyld9csrjz8p6l0ik28gz23y6rcy-RStudio-1.2.1335.drv' failed with exit code 1; last 10 log lines:
    inflating: gwt-2.8.1/samples/Showcase/build.xml
  'dependencies/common/dictionaries/de_AT.aff' -> '/nix/store/zkp731a7a3v7rvgkgc373wkdbh842nzj-hunspell-dict-de-at-j3e-20161207/share/hunspell/de_AT.aff'
  'dependencies/common/dictionaries/de_AT.dic' -> '/nix/store/zkp731a7a3v7rvgkgc373wkdbh842nzj-hunspell-dict-de-at-j3e-20161207/share/hunspell/de_AT.dic'
  'dependencies/common/dictionaries/de_CH.aff' -> '/nix/store/nxla8247xk5xrax2hlacqszhw73gjizr-hunspell-dict-de-ch-j3e-20161207/share/hunspell/de_CH.aff'
  'dependencies/common/dictionaries/de_CH.dic' -> '/nix/store/nxla8247xk5xrax2hlacqszhw73gjizr-hunspell-dict-de-ch-j3e-20161207/share/hunspell/de_CH.dic'
  'dependencies/common/dictionaries/de_DE.aff' -> '/nix/store/sycjm22igxvkdhzp0w5ikcrzsx79pra7-hunspell-dict-de-de-j3e-20161207/share/hunspell/de_DE.aff'
  'dependencies/common/dictionaries/de_DE.dic' -> '/nix/store/sycjm22igxvkdhzp0w5ikcrzsx79pra7-hunspell-dict-de-de-j3e-20161207/share/hunspell/de_DE.dic'
  'dependencies/common/dictionaries/en_AU.aff' -> '/nix/store/xqzdp449ypl2s8mwnkhi60abcx8h8rsc-hunspell-dict-en-au-wordlist-2018.04.16/share/hunspell/en_AU.aff'
  'dependencies/common/dictionaries/en_AU.dic' -> '/nix/store/xqzdp449ypl2s8mwnkhi60abcx8h8rsc-hunspell-dict-en-au-wordlist-2018.04.16/share/hunspell/en_AU.dic'
  ln: failed to create symbolic link 'dependencies/common/dictionaries/en_AU.aff': File exists
cannot build derivation '/nix/store/syra6vhk1z8yyrvx6gvr50qlxzchpmx0-RStudio-1.2.1335-wrapper.drv': 1 dependencies couldn't be built
```
