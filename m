From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: init at 2.20
Date: Tue, 31 Jul 2018 21:51:25 +0000
Message-ID: <44178.c409379738@nixpkgs.nixlore.dev>
In-Reply-To: <44178@nixpkgs.nixlore.dev>
References: <44178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44178#issuecomment-409379738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44178&attempt_id=564c53b9-6cc0-4ee6-9a3b-aeda74abaa7c)

Attempted: liblinear

Partial log (click to expand)
```
else \
        SHARED_LIB_FLAG="-shared -Wl,-soname,liblinear.so.3"; \
fi; \
clang++ ${SHARED_LIB_FLAG} linear.o tron.o blas/blas.a -o liblinear.so.3
installing
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pbhq6pp09gaf1xkwr42mmxri0rf70yw-liblinear-2.20/lib  /nix/store/5pbhq6pp09gaf1xkwr42mmxri0rf70yw-liblinear-2.20/bin
patching script interpreter paths in /nix/store/5pbhq6pp09gaf1xkwr42mmxri0rf70yw-liblinear-2.20
/nix/store/5pbhq6pp09gaf1xkwr42mmxri0rf70yw-liblinear-2.20
```
