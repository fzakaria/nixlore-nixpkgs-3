From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.0 -> 1.4.1
Date: Sat, 04 Nov 2017 15:19:40 +0000
Message-ID: <31231.c341904930@nixpkgs.nixlore.dev>
In-Reply-To: <31231@nixpkgs.nixlore.dev>
References: <31231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31231#issuecomment-341904930
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nox reports build failures: (no idea if this is new)

```
; compiling (DECLAIM (INLINE MAKE-STATIC-VECTOR))
; compiling (DEFUN MAKE-STATIC-VECTOR ...)
; compiling (DEFINE-COMPILER-MACRO MAKE-STATIC-VECTOR ...)builder for ‘/nix/store/q42750p8qdb3mcrik8yxwm8dw8jvlxaf-lisp-iolib-v0.8.3.drv’ failed with exit code 1
error: build of ‘/nix/store/q42750p8qdb3mcrik8yxwm8dw8jvlxaf-lisp-iolib-v0.8.3.drv’ failed
```
