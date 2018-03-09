From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipelight: 0.2.8 -> 0.2.8.2
Date: Fri, 09 Mar 2018 17:15:52 +0000
Message-ID: <36671.c371879212@nixpkgs.nixlore.dev>
In-Reply-To: <36671@nixpkgs.nixlore.dev>
References: <36671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36671#issuecomment-371879212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36671&attempt_id=018d7581-27b1-4182-9572-32f96f9ee16f)

Partial log (click to expand)
```
shrinking /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/lib/pipelight/libpipelight-widevine.so
shrinking /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/lib/pipelight/libpipelight-silverlight4.so
shrinking /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/share/pipelight/pluginloader.exe
shrinking /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/share/pipelight/winecheck.exe
gzipping man pages under /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/lib  /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2/bin 
patching script interpreter paths in /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2
checking for references to /tmp/nix-build-pipelight-0.2.8.2.drv-0 in /nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2...
/nix/store/sz5k31z1y93w4qq9jn4vcydz9vz2zcad-pipelight-0.2.8.2
```
