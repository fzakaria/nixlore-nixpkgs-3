From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 05:36:40 +0000
Message-ID: <37662.c375550511@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375550511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=ae7f96c3-8fe1-4b7b-b9bd-027d50b56acc)

Attempted: transcode, gstreamer

Partial log (click to expand)
```
-transcode-1.1.7/lib/transcode/export_pcm.so
shrinking /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/lib/transcode/filter_normalize.so
shrinking /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/lib/transcode/filter_extsub2.so
shrinking /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/lib/transcode/filter_smartbob.so
shrinking /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/lib/transcode/import_ogg.so
gzipping man pages under /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/lib  /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7/bin 
patching script interpreter paths in /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7
checking for references to /tmp/nix-build-transcode-1.1.7.drv-0 in /nix/store/v2jn5af1whpakp7vvw67jw5shcsj9gs1-transcode-1.1.7...
```
