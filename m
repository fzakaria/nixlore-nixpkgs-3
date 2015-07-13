From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Popcorn time changed their package format / download source
Date: Mon, 13 Jul 2015 14:43:10 +0000
Message-ID: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bobvanderlinden,

I cannot get the new package format to work. This is what I have so far: https://github.com/MasseGuillaume/nixpkgs/blob/a2505fcac96681d118dd561f1652a340d101b6c7/pkgs/applications/video/popcorntime/default.nix#L26
1. new mirror
   1. mirror 1: http://178.62.189.137/build/Popcorn-Time-0.3.8-0-Linux-64.tar.xz
   2. mirror 2: http://104.131.61.151/build/Popcorn-Time-0.3.8-0-Linux-64.tar.xz
2. new package format

> - Node Webkit 12.1 (now known as nw.js)

package content:

```
CHANGELOG.md  install           LICENSE.txt  node_modules  package.json  popcorntime.png  src
icudtl.dat    libffmpegsumo.so  locales      nw.pak        Popcorn-Time  README.md
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8800
