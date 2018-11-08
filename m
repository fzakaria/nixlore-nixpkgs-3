From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trivial: tiny cleanups and fixes
Date: Thu, 08 Nov 2018 05:39:09 +0000
Message-ID: <49864.c436879591@nixpkgs.nixlore.dev>
In-Reply-To: <49864@nixpkgs.nixlore.dev>
References: <49864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49864#issuecomment-436879591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49864&attempt_id=d355f669-9a2f-443a-b3f0-7782056211a5)

Attempted: espeak-ng, mesa

Partial log (click to expand)
```
these paths will be fetched (2.21 MiB download, 6.75 MiB unpacked):
  /nix/store/0s5x9k8c4qz93kh7d20gd4kapyg7l8z2-espeak-ng-1.49.2
  /nix/store/3l366nd30bzpyyh8lfdgxbs540qqwn8z-pcaudiolib-2016-07-19
copying path '/nix/store/3l366nd30bzpyyh8lfdgxbs540qqwn8z-pcaudiolib-2016-07-19' from 'https://cache.nixos.org'...
copying path '/nix/store/0s5x9k8c4qz93kh7d20gd4kapyg7l8z2-espeak-ng-1.49.2' from 'https://cache.nixos.org'...
/nix/store/0s5x9k8c4qz93kh7d20gd4kapyg7l8z2-espeak-ng-1.49.2
/nix/store/mfbspg0y079dl8dcrk5rsh3mh10wjwmp-mesa-noglu-18.2.2
```
