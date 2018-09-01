From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler 0.61: patch against CVE-2018-13988
Date: Sat, 01 Sep 2018 21:10:36 +0000
Message-ID: <45916.c417887198@nixpkgs.nixlore.dev>
In-Reply-To: <45916@nixpkgs.nixlore.dev>
References: <45916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45916#issuecomment-417887198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45916&attempt_id=25d40f7b-db54-4810-97c5-3baa183874fc)

Attempted: poppler_0_61

Partial log (click to expand)
```
shrinking /nix/store/lq2v53iyswd351bc7k8kprjw73izrn58-poppler-glib-0.61.0/lib/libpoppler-glib.so.8.9.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lq2v53iyswd351bc7k8kprjw73izrn58-poppler-glib-0.61.0/lib
patching script interpreter paths in /nix/store/lq2v53iyswd351bc7k8kprjw73izrn58-poppler-glib-0.61.0
checking for references to /build in /nix/store/lq2v53iyswd351bc7k8kprjw73izrn58-poppler-glib-0.61.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/669g1pg20dw6rp52bvbwlnkirad5hmf6-poppler-glib-0.61.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/669g1pg20dw6rp52bvbwlnkirad5hmf6-poppler-glib-0.61.0-dev/lib
patching script interpreter paths in /nix/store/669g1pg20dw6rp52bvbwlnkirad5hmf6-poppler-glib-0.61.0-dev
checking for references to /build in /nix/store/669g1pg20dw6rp52bvbwlnkirad5hmf6-poppler-glib-0.61.0-dev...
```
