From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libid3tag: patch CVE-2017-11550 and CVE-2017-11551
Date: Thu, 01 Nov 2018 13:31:47 +0000
Message-ID: <49585.c435041745@nixpkgs.nixlore.dev>
In-Reply-To: <49585@nixpkgs.nixlore.dev>
References: <49585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49585#issuecomment-435041745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49585&attempt_id=c8c8e1fe-18db-4572-98bd-2b24b14e4881)

Attempted: libid3tag

The following builds were skipped because they don't evaluate on x86_64-darwin: minidlna

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-libid3tag-0.15.1b.drv-0/libid3tag-0.15.1b'
post-installation fixup
Patching '/nix/store/dy83qdmpjl6wzg6h3mv5nf6m7najqyl2-libid3tag-0.15.1b-dev/lib/pkgconfig/id3tag.pc' includedir to output /nix/store/dy83qdmpjl6wzg6h3mv5nf6m7najqyl2-libid3tag-0.15.1b-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1awcapb7dvbbvvx9j5h4vnbyrbzdfb2p-libid3tag-0.15.1b/lib
patching script interpreter paths in /nix/store/1awcapb7dvbbvvx9j5h4vnbyrbzdfb2p-libid3tag-0.15.1b
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy83qdmpjl6wzg6h3mv5nf6m7najqyl2-libid3tag-0.15.1b-dev/lib
patching script interpreter paths in /nix/store/dy83qdmpjl6wzg6h3mv5nf6m7najqyl2-libid3tag-0.15.1b-dev
/nix/store/1awcapb7dvbbvvx9j5h4vnbyrbzdfb2p-libid3tag-0.15.1b
```
