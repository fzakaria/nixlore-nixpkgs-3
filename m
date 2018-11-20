From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 00:59:35 +0000
Message-ID: <50810.c440097518@nixpkgs.nixlore.dev>
In-Reply-To: <50810@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#issuecomment-440097518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50810&attempt_id=929c1575-1cdf-40fb-8240-79f64324cc61)

Attempted: termonad

Partial log (click to expand)
```
CallStack (from HasCallStack):
  error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:167:8 in haskell-gi-0.21.5-8TMPbZXMdzR6DkzsG709n8:Data.GI.CodeGen.LibGIRepository
builder for '/nix/store/6qpi0yv2pd9533ffabs9lddmr51m1fip-gi-gdkpixbuf-2.0.16.drv' failed with exit code 1
cannot build derivation '/nix/store/ibhcqy0sppb0hrcxymazwndjgibf9p3j-gi-gdk-3.0.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwbc4wd5p70dbhyh27yj5cz8bc8jymad-gi-gtk-3.0.26.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r1ggxjdlnfpy5g21wk6rkjn972qjjdi0-gi-vte-2.91.19.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hfndigsvrksl5zymva0qy62bdxsg680s-termonad-1.0.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8s8xg5cqkvw2j5d5rf3w1krxgnpmjr5x-ghc-8.4.4-with-packages.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cf15q4yv5dim42z0f8b03wsvjih6fhwz-termonad-with-packages-8.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cf15q4yv5dim42z0f8b03wsvjih6fhwz-termonad-with-packages-8.4.4.drv' failed
```
