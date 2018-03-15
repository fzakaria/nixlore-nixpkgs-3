From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 03:32:26 +0000
Message-ID: <37058.c373249958@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373249958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=c1129c9b-2f1a-4e8e-9183-6a0a440a39cd)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8h6qhd3cmpv07gqm00wgzh2xnzg764vw-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/8h6qhd3cmpv07gqm00wgzh2xnzg764vw-libxml2-2.9.8-py
checking for references to /build in /nix/store/8h6qhd3cmpv07gqm00wgzh2xnzg764vw-libxml2-2.9.8-py...
Moving /nix/store/p6afsiv9112m5dvlhgr4rn6vv3prlc3n-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/gv1ginr7zs2vqbll73rwyyxlnk0vmw4h-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/p6afsiv9112m5dvlhgr4rn6vv3prlc3n-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/lfscpas5dnc4jii7qcm8f6zrn6ckplg5-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/gv1ginr7zs2vqbll73rwyyxlnk0vmw4h-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/lfscpas5dnc4jii7qcm8f6zrn6ckplg5-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/jhyml98yq75n15dk85w0ga4jap887nny-libxml2-2.9.8-man/share/man/man1 to /nix/store/p6afsiv9112m5dvlhgr4rn6vv3prlc3n-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/jhyml98yq75n15dk85w0ga4jap887nny-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/p6afsiv9112m5dvlhgr4rn6vv3prlc3n-libxml2-2.9.8-bin
```
