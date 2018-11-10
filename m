From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9.4 -> 2.0.9.5
Date: Sat, 10 Nov 2018 07:57:02 +0000
Message-ID: <50141.c437566257@nixpkgs.nixlore.dev>
In-Reply-To: <50141@nixpkgs.nixlore.dev>
References: <50141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50141#issuecomment-437566257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50141&attempt_id=8a2e095f-964a-48f1-b5fc-4b55db4af156)

Attempted: deepin.dtkcore

Partial log (click to expand)
```
shrinking /nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5/lib/libdtk-2.0.6/DCore/bin/deepin-os-release
shrinking /nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5/lib/libdtkcore.so.2.0.6
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5/lib
patching script interpreter paths in /nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5
checking for references to /build in /nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5...
wrapping `/nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5/lib/dtk2/dtk-translate.py'...
wrapping `/nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5/lib/dtk2/dtk-license.py'...
postPatchMkspecs
/nix/store/2la7r6z2l42jwjzzw69ggka9k02sy3gs-dtkcore-2.0.9.5
```
