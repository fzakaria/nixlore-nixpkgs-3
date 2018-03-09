From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse : init at unstable-2018-02-20
Date: Fri, 09 Mar 2018 21:29:07 +0000
Message-ID: <35042.c371950308@nixpkgs.nixlore.dev>
In-Reply-To: <35042@nixpkgs.nixlore.dev>
References: <35042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35042#issuecomment-371950308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35042&attempt_id=674280cb-96b0-4d79-a48b-8e45dbb5d7e6)

Partial log (click to expand)
```
shrinking /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/lib/libsquashfuse.so.0.0.0
shrinking /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/lib/libfuseprivate.so.0.0.0
shrinking /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/bin/squashfuse_ll
shrinking /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/bin/squashfuse
gzipping man pages under /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/lib  /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20/bin 
patching script interpreter paths in /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20
checking for references to /tmp/nix-build-squashfuse-unstable-2018-02-20.drv-0 in /nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20...
/nix/store/x1hyx313jbkl7gvx13n2gpf6bmrb5aqp-squashfuse-unstable-2018-02-20
```
