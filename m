From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix build
Date: Fri, 14 Sep 2018 17:46:03 +0000
Message-ID: <46663.c421433942@nixpkgs.nixlore.dev>
In-Reply-To: <46663@nixpkgs.nixlore.dev>
References: <46663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46663#issuecomment-421433942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46663&attempt_id=77771ce3-f109-4b05-a4a4-900236527bc4)

Attempted: geis

Partial log (click to expand)
```
shrinking /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/lib/python3.6/site-packages/_geis_bindings.so
shrinking /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/lib/libgeis.so.1.3.0
gzipping man pages under /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/lib  /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/bin
patching script interpreter paths in /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17
/nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/bin/.geisview-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17/bin/.pygeis-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17...
/nix/store/m4fbscdwxs2mhy0z2yvn9mj6cxy5372b-geis-2.2.17
```
