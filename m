From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 02:10:50 +0000
Message-ID: <40906.c390840371@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390840371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40906&attempt_id=df4a7b41-de02-4fe8-805a-3e371d5bae82)

Attempted: aprutil, heimdal, librdf_raptor2, librdf_rasqal, librdf_redland

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/lib  /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/bin  /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/sbin
patching script interpreter paths in /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0
/nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0...
moving /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/sbin/* to /nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0/bin
/nix/store/dhm40dvgr8bva82gn3s7z5mj1rx30mxv-apr-util-1.6.1
/nix/store/0dg5z3s8i58lr48simiz36pp2s8d65sc-heimdal-7.5.0
/nix/store/rzld2x89pr894jp3jnwhwxk09diz7h8b-raptor2-2.0.15
/nix/store/2d995cr8lrclrrfcp9521gyjayzsciln-rasqal-0.9.33
/nix/store/l9f2id28xlg1l56cwshdkf95wwxds9ad-redland-1.0.17
```
