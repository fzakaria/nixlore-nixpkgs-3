From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: fix build
Date: Tue, 13 Mar 2018 17:34:09 +0000
Message-ID: <36659.c372752194@nixpkgs.nixlore.dev>
In-Reply-To: <36659@nixpkgs.nixlore.dev>
References: <36659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36659#issuecomment-372752194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36659&attempt_id=4215d580-7995-48b8-9c20-b8e0dcb3b032)

Attempted: freeorion

Partial log (click to expand)
```
shrinking /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/bin/freeorionca
shrinking /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/lib/freeorion/libGiGiSDL.so
shrinking /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/lib/freeorion/libfreeorioncommon.so
shrinking /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/lib/freeorion/libGiGi.so
shrinking /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/lib/freeorion/libfreeorionparse.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/lib  /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/bin 
patching script interpreter paths in /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1
/nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1/fixpaths/fix-paths: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-freeorion-0.4.7.1.drv-0 in /nix/store/awi0fsryc12sm2n80csph3rrsdmh40jd-freeorion-0.4.7.1...
```
