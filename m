From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam won't install - cannot download ... from any mirror
Date: Thu, 18 Apr 2019 15:02:05 +0000
Message-ID: <57254.c484546790@nixpkgs.nixlore.dev>
In-Reply-To: <57254@nixpkgs.nixlore.dev>
References: <57254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57254#issuecomment-484546790
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this again on `nixos-unstable`.
```
trying http://repo.steampowered.com/steamrt/pool/main/g/gtk2-engines/gtk2-engines_2.20.2-1ubuntu1+srt5_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download gcc-5-base.deb from any mirror
builder for '/nix/store/xjhzkmgi38rbv58f44fvgwaknrpmmqwl-gcc-5-base.deb.drv' failed with exit code 1
building '/nix/store/zb2jsvwh7x8s5j1dfl6m248017s1lq7s-libappindicator1.deb.drv'...
building '/nix/store/qaci9p0jiqr2c278f47rams3xj7wgnnq-libasn1-8-heimdal.deb.drv'...
building '/nix/store/j4798x31sf22wj7g1f2k953xr1r7xbya-libasound2-plugins.deb.drv'...
cannot build derivation '/nix/store/v2magnwnfv2g69ylbrl5b1ri4l28m7yy-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d5djsj6l4i3f9f26rblzr3yqvdn0zc8q-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lcyb9aj61d9frf5z5xkda4898hkfkh7h-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ka6b14ms7qjd0ynb5q2k2x723dcf2fwb-steam-usr-multi.drv': 1 dependencies couldn't be built
building '/nix/store/yskq22fl594vxfzxgcv5aj9wh1nxd4jk-node-textlint-11.2.3.drv'...
building '/nix/store/63fkq4hsi69x361ijiaxbmbcqv6gc9kh-source.drv'...
building '/nix/store/jggic3x2s5i3dn5pc40zwrh47918dngs-source.drv'...
cannot build derivation '/nix/store/dqj5hpll6jjsa97yh6pmnjnh3a5vljbl-steam-fhs.drv': 1 dependencies couldn't be built
building '/nix/store/825z0796kc1n3m6m5lv8sh0grnsqv3c6-steam_1.0.0.59.tar.gz.drv'...
building '/nix/store/4a9ll6bw2j3qn8gxjj84afry357dg5q9-texlive-combined-2018.drv'...
cannot build derivation '/nix/store/grlyibf06svjcpv0hb46qqpa3kja8zff-steam-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ihywgqb03zcrxzgmnc6mrj04gpi88265-steam.drv': 1 dependencies couldn't be built
```
