From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.8.6 -> 0.9.0
Date: Fri, 16 Mar 2018 14:40:32 +0000
Message-ID: <37175.c373733879@nixpkgs.nixlore.dev>
In-Reply-To: <37175@nixpkgs.nixlore.dev>
References: <37175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37175#issuecomment-373733879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37175&attempt_id=02f91a94-26d0-4fa1-a00f-c47820b931cb)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/lib/libdrumkv1_ui.so.0.9.0
shrinking /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/lib/libdrumkv1.so.0.9.0
gzipping man pages under /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/lib  /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0/bin
patching script interpreter paths in /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0
checking for references to /build in /nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0...
postPatchMkspecs
/nix/store/vb4x0rc5w6b0y4mampq63kqyyvx1gq3i-drumkv1-0.9.0
```
