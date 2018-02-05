From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.7.5 -> 1.7.11
Date: Mon, 05 Feb 2018 11:48:49 +0000
Message-ID: <34619.c363062285@nixpkgs.nixlore.dev>
In-Reply-To: <34619@nixpkgs.nixlore.dev>
References: <34619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34619#issuecomment-363062285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34619&attempt_id=8adecfe1-a2a7-40f8-b6a8-48f6f9782c4a)

Partial log (click to expand)
```
  inflating: /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib/electron/locales/ja.pak  
  inflating: /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib/electron/locales/nb.pak  
shrinking RPATHs of ELF executables and libraries in /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11
shrinking /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib/electron/electron
shrinking /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib/electron/libffmpeg.so
shrinking /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib/electron/libnode.so
stripping (with flags -S) in /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/lib  /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11/bin 
patching script interpreter paths in /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11
checking for references to /tmp/nix-build-electron-1.7.11.drv-0 in /nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11...
/nix/store/1410zkfr47ykbd6y1fcadfz49cxnd5h6-electron-1.7.11
```
