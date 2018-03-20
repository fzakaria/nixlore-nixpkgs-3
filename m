From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyamlcpp: 0.6.1 -> 0.6.2
Date: Tue, 20 Mar 2018 21:36:50 +0000
Message-ID: <37490.c374765380@nixpkgs.nixlore.dev>
In-Reply-To: <37490@nixpkgs.nixlore.dev>
References: <37490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37490#issuecomment-374765380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37490&attempt_id=5bf0e2fe-3c19-4ad6-91b4-596cc4819197)

Attempted: mongodb

The following builds were skipped because they don't evaluate on x86_64-darwin: interception-tools, powerdns

Partial log (click to expand)
```
ld: warning: directory not found for option '-L/nix/store/mzpva1xxm8zhnyz8y48h10w3sa0lab2d-apple-framework-Security/lib'
ld: warning: option -noall_load is obsolete and being ignored
Install file: "build/nixos/mongo/mongoperf" as "/nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10/bin/mongoperf"
chmod 755 /nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10/bin/mongoperf
scons: done building targets.
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10/lib  /nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10/bin
patching script interpreter paths in /nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10
/nix/store/cjzhrag4hhsvn62mzdnsnrdf1vq1v5rv-mongodb-3.4.10
```
