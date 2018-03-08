From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: 4.64 -> 4.65
Date: Thu, 08 Mar 2018 18:38:57 +0000
Message-ID: <36549.c371581789@nixpkgs.nixlore.dev>
In-Reply-To: <36549@nixpkgs.nixlore.dev>
References: <36549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36549#issuecomment-371581789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36549&attempt_id=4e274d76-1a5f-42aa-a245-faff6402ae08)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-glpk-4.65.drv-0/glpk-4.65'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-glpk-4.65.drv-0/glpk-4.65'
make[1]: Leaving directory '/private/tmp/nix-build-glpk-4.65.drv-0/glpk-4.65'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3cbi6n3ibs25np35bpmj0nw1krbmmv8-glpk-4.65/lib  /nix/store/p3cbi6n3ibs25np35bpmj0nw1krbmmv8-glpk-4.65/bin
patching script interpreter paths in /nix/store/p3cbi6n3ibs25np35bpmj0nw1krbmmv8-glpk-4.65
/nix/store/p3cbi6n3ibs25np35bpmj0nw1krbmmv8-glpk-4.65
```
