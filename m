From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 13:24:34 +0000
Message-ID: <37104.c373374207@nixpkgs.nixlore.dev>
In-Reply-To: <37104@nixpkgs.nixlore.dev>
References: <37104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37104#issuecomment-373374207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37104&attempt_id=29ae08ff-b538-4fb5-9b0d-baab192d89de)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/lib/libsamplv1.so.0.9.0
shrinking /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/lib/libsamplv1_ui.so.0.9.0
gzipping man pages under /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/lib  /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0/bin 
patching script interpreter paths in /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0
checking for references to /tmp/nix-build-samplv1-0.9.0.drv-0 in /nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0...
postPatchMkspecs
/nix/store/qykrhn0p2fv48gyckvdgw9r621cy2s3y-samplv1-0.9.0
```
