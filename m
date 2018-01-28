From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: Fix build on non x86_64 platforms
Date: Sun, 28 Jan 2018 04:03:13 +0000
Message-ID: <34316.r92042719@nixpkgs.nixlore.dev>
In-Reply-To: <34316@nixpkgs.nixlore.dev>
References: <34316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34316#pullrequestreview-92042719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib/lv2/JuceDemoPlugin.lv2/JuceDemoPlugin.so
shrinking /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib/lv2/Wolpertinger.lv2/Wolpertinger.so
shrinking /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib/lv2/drumsynth.lv2/drumsynth.so
shrinking /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib/lv2/drowaudio-distortion.lv2/drowaudio-distortion.so
shrinking /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib/lv2/Obxd.lv2/Obxd.so
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/lib  /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01/bin 
patching script interpreter paths in /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01
checking for references to /tmp/nix-build-distrho-ports-unstable-2018-01-01.drv-0 in /nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01...
/nix/store/03g1m4rpxcjynbh4kw8zpsrw0f7q5q4x-distrho-ports-unstable-2018-01-01
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34316
