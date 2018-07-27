From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update skarnet packages & add ssl support to s6-networking
Date: Fri, 27 Jul 2018 07:28:15 +0000
Message-ID: <44145.c408336230@nixpkgs.nixlore.dev>
In-Reply-To: <44145@nixpkgs.nixlore.dev>
References: <44145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44145#issuecomment-408336230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44145&attempt_id=4578e4d6-9744-4c4c-bf49-32e52b5347c4)

Attempted: execline, s6, s6-dns, s6-networking, s6-rc, skalibs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6amh3nr938zf1m10x4w1i6v3isf9dgqj-s6-rc-0.4.0.1
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6amh3nr938zf1m10x4w1i6v3isf9dgqj-s6-rc-0.4.0.1
checking for references to /build in /nix/store/6amh3nr938zf1m10x4w1i6v3isf9dgqj-s6-rc-0.4.0.1...
/nix/store/x6c0jigq999wm6m7b0q7v6kaavi58lgd-execline-2.5.0.0-bin
/nix/store/64zjapm93g549mp6l5p7sqa5mz5qzxv3-s6-2.7.1.1
/nix/store/xzl8dpsrs3asldbq7d6pg7mm8xq98c74-s6-dns-2.3.0.0-bin
/nix/store/1x6n1xshns43bzlb1h0922djs0d9p0v0-s6-networking-2.3.0.2-bin
/nix/store/va15mb9n88vjg6f6b7gqr17c9nivm7wj-s6-rc-0.4.0.1-bin
/nix/store/yzbjjpdhk5376579i0ldzskm9gvk3qdd-skalibs-2.6.4.0-lib
```
