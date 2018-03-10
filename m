From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarp: 2.3.68 -> 2.3.70.2
Date: Sat, 10 Mar 2018 03:52:14 +0000
Message-ID: <36726.c372000236@nixpkgs.nixlore.dev>
In-Reply-To: <36726@nixpkgs.nixlore.dev>
References: <36726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36726#issuecomment-372000236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36726&attempt_id=4c7fe7a5-ca36-4aad-86ea-21e40a8895dc)

Partial log (click to expand)
```
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_init.so.2.3.70.2
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_sig.so.2.3.70.2
shrinking /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib/libYARP_OS.so.2.3.70.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/lib  /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2/bin
patching script interpreter paths in /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2
checking for references to /build in /nix/store/z1bmgclim7g2srzbrqv8j1xgdlkr2xmh-yarp-2.3.70.2...
```
