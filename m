From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 02:44:20 +0000
Message-ID: <35946.c369102524@nixpkgs.nixlore.dev>
In-Reply-To: <35946@nixpkgs.nixlore.dev>
References: <35946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35946#issuecomment-369102524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35946&attempt_id=33a4c934-b656-4cb1-ac69-b8e6af432ba1)

Partial log (click to expand)
```
shrinking /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/lib/lv2/padthv1.lv2/padthv1_ui.so
shrinking /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/lib/libpadthv1.so.0.8.6
gzipping man pages under /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/lib  /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6/bin 
patching script interpreter paths in /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6
checking for references to /tmp/nix-build-padthv1-0.8.6.drv-0 in /nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6...
postPatchMkspecs
/nix/store/qym51fhm41wgvcfjx3r36n9ldh5y25qv-padthv1-0.8.6
```
