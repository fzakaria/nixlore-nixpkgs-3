From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.10.0 -> 6.11.0
Date: Mon, 21 May 2018 03:11:03 +0000
Message-ID: <40860.c390541818@nixpkgs.nixlore.dev>
In-Reply-To: <40860@nixpkgs.nixlore.dev>
References: <40860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40860#issuecomment-390541818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40860&attempt_id=e625bfa2-e2cd-4e76-b17f-a19761d08fd3)

Attempted: csound

Partial log (click to expand)
```
shrinking /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib/csound/plugins64-6.0/libcs_date.so
shrinking /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib/csound/plugins64-6.0/libampmidid.so
shrinking /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib/csound/plugins64-6.0/libsignalflowgraph.so
shrinking /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib/csound/plugins64-6.0/libmixer.so
shrinking /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib/libcsound64.so.6.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/lib  /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0/bin
patching script interpreter paths in /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0
checking for references to /build in /nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0...
/nix/store/miyq2ljzq8cx0g3ysq4kr09xhnydaapk-csound-6.11.0
```
