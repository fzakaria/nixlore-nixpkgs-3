From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Tue, 14 Aug 2018 15:12:29 +0000
Message-ID: <44820.c412907181@nixpkgs.nixlore.dev>
In-Reply-To: <44820@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#issuecomment-412907181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44820&attempt_id=9bc34e26-4fe7-4e5a-b968-0dc68dd50bf2)

Attempted: geoclue2

Partial log (click to expand)
```
Wrapping program /nix/store/r2459i9fdj1l1f91fjhlygrgi0bzdabq-geoclue-2.4.12/libexec/geoclue-2.0/demos/where-am-i
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2459i9fdj1l1f91fjhlygrgi0bzdabq-geoclue-2.4.12/lib  /nix/store/r2459i9fdj1l1f91fjhlygrgi0bzdabq-geoclue-2.4.12/libexec
patching script interpreter paths in /nix/store/r2459i9fdj1l1f91fjhlygrgi0bzdabq-geoclue-2.4.12
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qy0yy4hdiqgl30ffs1z5cia3hgxqn4b5-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/qy0yy4hdiqgl30ffs1z5cia3hgxqn4b5-geoclue-2.4.12-dev
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gqm8prlc21jfk5pvawzqywpgal582sld-geoclue-2.4.12-devdoc
/nix/store/r2459i9fdj1l1f91fjhlygrgi0bzdabq-geoclue-2.4.12
```
