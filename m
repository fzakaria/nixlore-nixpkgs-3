From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlsfonts: 1.0.5 -> 1.0.6
Date: Sun, 18 Mar 2018 16:10:17 +0000
Message-ID: <37248.c374011380@nixpkgs.nixlore.dev>
In-Reply-To: <37248@nixpkgs.nixlore.dev>
References: <37248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37248#issuecomment-374011380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37248&attempt_id=b7ed68ed-6c07-4e74-83ce-5303c8925be1)

Attempted: xlsfonts

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5czz0p63ij1pqs7iqlama98hxsbim25b-curl-7.59.0-devdoc
building '/nix/store/hv169z5p313l1pwx2kc8nga74758kbcn-xlsfonts-1.0.6.tar.bz2.drv'...

trying http://xorg.freedesktop.org/releases/individual/app/xlsfonts-1.0.6.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   358  100   358    0     0   1115      0 --:--:-- --:--:-- --:--:--  1115
100  130k  100  130k    0     0   129k      0  0:00:01  0:00:01 --:--:--  477k
cannot build derivation '/nix/store/5hxi268f456almyfgmy8mjk7f96j3l1j-xlsfonts-1.0.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5hxi268f456almyfgmy8mjk7f96j3l1j-xlsfonts-1.0.6.drv' failed
```
