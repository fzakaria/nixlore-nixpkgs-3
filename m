From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburcu: 0.9.5 -> 0.10.1
Date: Tue, 27 Feb 2018 06:09:49 +0000
Message-ID: <35810.c368758666@nixpkgs.nixlore.dev>
In-Reply-To: <35810@nixpkgs.nixlore.dev>
References: <35810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35810#issuecomment-368758666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35810&attempt_id=94f115c0-e2dc-4487-935b-c934f57f8cd1)

Partial log (click to expand)
```
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu-bp.so.6.0.0
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu.so.6.0.0
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu-signal.so.6.0.0
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu-common.so.6.0.0
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu-qsbr.so.6.0.0
shrinking /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib/liburcu-cds.so.6.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1/lib 
patching script interpreter paths in /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1
checking for references to /tmp/nix-build-liburcu-0.10.1.drv-0 in /nix/store/hfqs5amwgnhsmp0jbyw5fbg5vvx7n60w-liburcu-0.10.1...
```
