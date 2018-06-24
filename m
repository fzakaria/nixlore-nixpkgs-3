From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.37.0 -> 0.37.1
Date: Sun, 24 Jun 2018 07:47:21 +0000
Message-ID: <42502.c399736919@nixpkgs.nixlore.dev>
In-Reply-To: <42502@nixpkgs.nixlore.dev>
References: <42502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42502#issuecomment-399736919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42502&attempt_id=115ccc09-0c09-493e-89f0-78e48f94938e)

Attempted: guitarix

Partial log (click to expand)
```
shrinking /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib/lv2/gx_amp.lv2/gx_amp_gui.so
shrinking /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib/lv2/gx_amp.lv2/gx_amp.so
shrinking /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib/libgxwmm.so
shrinking /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib/libgxwmm.so.0.1
shrinking /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib/libgxw.so.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/lib  /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1/bin
patching script interpreter paths in /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1
checking for references to /build in /nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1...
/nix/store/x86ygpwjzlpcfxphr58s2n3z9xjmn0kg-guitarix-0.37.1
```
