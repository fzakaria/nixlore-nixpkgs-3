From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [18.03]: Cherry-pick various fixes from master
Date: Thu, 12 Apr 2018 11:05:32 +0000
Message-ID: <38823.c380766679@nixpkgs.nixlore.dev>
In-Reply-To: <38823@nixpkgs.nixlore.dev>
References: <38823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38823#issuecomment-380766679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38823&attempt_id=1334fd95-e08a-45e2-bc55-01d6c1a153ff)

Attempted: commandergenius, hpx, opendylan, openshift

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0
shrinking /nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0/bin/CGeniusExe
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0/bin
patching script interpreter paths in /nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0
checking for references to /tmp/nix-build-commandergenius-2.2.0.drv-0 in /nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0...
/nix/store/6i0ga5bqczwfz147rayc7nf0sw16w2y8-commandergenius-2.2.0
/nix/store/kzrqmpzfylaq0mll868qmgqbb24fwxwr-hpx-1.1.0
/nix/store/rbbxyvdnrck4ifa9lsgnwy4jksm54flw-opendylan-2016.1pre
/nix/store/q11jz1wzgmcc7y96cpp2a9by5h61dr91-openshift-origin-3.9.0
```
