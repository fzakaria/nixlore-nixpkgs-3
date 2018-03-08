From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.09.0 -> 6.10.0
Date: Thu, 08 Mar 2018 15:22:41 +0000
Message-ID: <36505.c371519515@nixpkgs.nixlore.dev>
In-Reply-To: <36505@nixpkgs.nixlore.dev>
References: <36505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36505#issuecomment-371519515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36505&attempt_id=c86e759b-952a-4691-ac08-d53daee06d21)

Partial log (click to expand)
```
shrinking /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib/csound/plugins64-6.0/libcs_date.so
shrinking /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib/csound/plugins64-6.0/libampmidid.so
shrinking /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib/csound/plugins64-6.0/libsignalflowgraph.so
shrinking /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib/csound/plugins64-6.0/libmixer.so
shrinking /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib/libcsound64.so.6.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/lib  /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0/bin
patching script interpreter paths in /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0
checking for references to /build in /nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0...
/nix/store/n2pirdls3brjpnqdsdhc79m9bjwz2k34-csound-6.10.0
```
