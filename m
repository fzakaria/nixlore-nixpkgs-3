From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.11.3 -> 1.12.0
Date: Fri, 21 Sep 2018 16:07:28 +0000
Message-ID: <47119.c423587895@nixpkgs.nixlore.dev>
In-Reply-To: <47119@nixpkgs.nixlore.dev>
References: <47119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47119#issuecomment-423587895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47119&attempt_id=b7187a6c-024a-42f1-8eec-05186c2b9c63)

Attempted: libinput

Partial log (click to expand)
```
   ?: 2 [write-objcode #<objcode 350e020> #<output: ice-9/eval.go.Y2KH7h 10>]
   ?: 1 [apply-smob/1 #<boot-closure 5961a0 (_ . _)> system-error ...]
   ?: 0 [close-port #<output: ice-9/eval.go.Y2KH7h 10>]

ERROR: make[2]: *** [Makefile:2235: ice-9/eval.go] Error 1
make[2]: Leaving directory '/build/guile-2.0.13/module'
make[1]: *** [Makefile:1838: all-recursive] Error 1
make[1]: Leaving directory '/build/guile-2.0.13'
make: *** [Makefile:1724: all] Error 2
error: unexpected end-of-file
```
