From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Wed, 12 Sep 2018 21:43:48 +0000
Message-ID: <46581.c420808196@nixpkgs.nixlore.dev>
In-Reply-To: <46581@nixpkgs.nixlore.dev>
References: <46581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46581#issuecomment-420808196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46581&attempt_id=9b70511d-1393-4644-9cd2-d6c2c015d4de)

Attempted: dd_rescue, dex, libfakeXinerama, localtime, sg3_utils, x11vnc, x2vnc, xpra

The following builds were skipped because they don't evaluate on aarch64-linux: flvtool2, vbetool

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/200vxwsjwc6gpl270646nbj1k184zmzx-localtime-2017-11-07
checking for references to /build in /nix/store/200vxwsjwc6gpl270646nbj1k184zmzx-localtime-2017-11-07...
/nix/store/xs99rh28vvymnd6iv6zdnyi1hvdvd8r1-dd_rescue-1.99.8
/nix/store/cy2rcmibyjfr8m5am7km24r6qpl8wm5z-dex-0.8.0
/nix/store/siladbns104iyvqiqinzialssz6wslsg-libfakeXinerama-0.1.0
/nix/store/200vxwsjwc6gpl270646nbj1k184zmzx-localtime-2017-11-07
/nix/store/686axh02s486zr6dd8309rzyspy6z71k-sg3_utils-1.42
/nix/store/7p24casm270gz978v7dfpwfvq34m5ddj-x11vnc-0.9.13
/nix/store/n4jpniw5gqsjbq63i115w9nysqkq23xb-x2vnc-1.7.2
/nix/store/izf9i3jwfnwf4lgi5nhp20b24566p8ic-xpra-2.3.3
```
