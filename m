From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.9 -> 2.4.10
Date: Sat, 31 Mar 2018 16:58:17 +0000
Message-ID: <38237.c377707346@nixpkgs.nixlore.dev>
In-Reply-To: <38237@nixpkgs.nixlore.dev>
References: <38237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38237#issuecomment-377707346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38237&attempt_id=98c6c384-832b-4f00-979b-ee0bb0203155)

Attempted: igv

Partial log (click to expand)
```
'igv.command' -> '/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/share/igv.command'
'igv.jar' -> '/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/share/igv.jar'
'igv.sh' -> '/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/share/igv.sh'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/bin
patching script interpreter paths in /nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10
/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ciwl4gsjc64gfwg9cs1dlm3fr3ng21jx-igv-2.4.10
```
