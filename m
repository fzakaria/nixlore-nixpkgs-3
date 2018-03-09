From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkdatabox: 0.9.2.0 -> 0.9.3.0
Date: Fri, 09 Mar 2018 01:17:03 +0000
Message-ID: <36589.c371680800@nixpkgs.nixlore.dev>
In-Reply-To: <36589@nixpkgs.nixlore.dev>
References: <36589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36589#issuecomment-371680800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36589&attempt_id=6384e25f-5283-4548-93ef-806f9397c37f)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-gtkdatabox-0.9.3.0.drv-0/gtkdatabox-0.9.3.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0
shrinking /nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0/lib/libgtkdatabox-0.9.3.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0/lib 
patching script interpreter paths in /nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0
checking for references to /tmp/nix-build-gtkdatabox-0.9.3.0.drv-0 in /nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0...
/nix/store/3axd91hc3vi45w0j8yw0qfgwip4cx9da-gtkdatabox-0.9.3.0
```
