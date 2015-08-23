From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Sun, 23 Aug 2015 19:25:38 +0000
Message-ID: <9343.c133906751@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-133906751
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 

```
strip:/nix/store/6iyd18y3pwsgjwsm03b2mqya1z1cdqs1-qtbase-5.4.2/lib/libQt5PlatformSupport.prl: File format not recognized
strip:/nix/store/6iyd18y3pwsgjwsm03b2mqya1z1cdqs1-qtbase-5.4.2/bin/syncqt.pl: File format not recognized
patching script interpreter paths in /nix/store/6iyd18y3pwsgjwsm03b2mqya1z1cdqs1-qtbase-5.4.2
/nix/store/6iyd18y3pwsgjwsm03b2mqya1z1cdqs1-qtbase-5.4.2/bin/syncqt.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g33gb293p9azw9l5y14zii2xq7p8i104-perl-5.20.2/bin/perl "
/nix/store/6iyd18y3pwsgjwsm03b2mqya1z1cdqs1-qtbase-5.4.2/mkspecs/macx-ios-clang/rename_main.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash  "
building path(s) ‘/nix/store/45qzxk7qfzkyrb7lli2x7xrbwwm2iy0s-qtactiveqt-5.4.2’
building path(s) ‘/nix/store/sr7qnwrsryacxjhfh8apgz08a76idp2m-qtsvg-5.4.2’
building path(s) ‘/nix/store/v61r1gqnd7gy51xsz1nbvn1rw29cc91q-qtxmlpatterns-5.4.2’
qmake: File exists
qmake: File exists
qmake: File exists
/nix/store/45qzxk7qfzkyrb7lli2x7xrbwwm2iy0s-qtactiveqt-5.4.2/share: No such file or directory
/nix/store/sr7qnwrsryacxjhfh8apgz08a76idp2m-qtsvg-5.4.2/share: No such file or directory
/nix/store/v61r1gqnd7gy51xsz1nbvn1rw29cc91q-qtxmlpatterns-5.4.2/share: No such file or directory
builder for ‘/nix/store/xdvkspg6q2rlwg2gp1jalv4dfs7psmrh-qtactiveqt-5.4.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/5sm8jkjymhqzv0vscfi9jkfg415l91w9-qttools-5.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zb0h3q9p5mahc0f46brfhdsz57yr9rls-qtscript-5.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4kfkbrlsrp6gmsvm6wyha0vqxxb0lrnq-qtcreator-3.4.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4kfkbrlsrp6gmsvm6wyha0vqxxb0lrnq-qtcreator-3.4.2.drv’ failed
```
