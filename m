From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: 10.0.1 -> 10.0.2
Date: Fri, 31 Aug 2018 21:07:19 +0000
Message-ID: <45881.c417789272@nixpkgs.nixlore.dev>
In-Reply-To: <45881@nixpkgs.nixlore.dev>
References: <45881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45881#issuecomment-417789272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45881&attempt_id=2fe70938-9742-4364-b33e-988741d97fdd)

Attempted: openjdk10

Partial log (click to expand)
```
  inflating: ZuluJCEPolicies/DISCLAIMER
  inflating: ZuluJCEPolicies/local_policy.jar
  inflating: ZuluJCEPolicies/US_export_policy.jar
post-installation fixup
moving /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10/man to /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10/share/man
gzipping man pages under /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10/lib  /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10/bin
patching script interpreter paths in /nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10
/nix/store/yzw373n4qjh475v7gm9c3g452xbhx6ka-zulu10.3+5-jdk10
```
