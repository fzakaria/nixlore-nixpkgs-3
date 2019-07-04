From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Thu, 04 Jul 2019 19:53:40 +0000
Message-ID: <64156.c508565937@nixpkgs.nixlore.dev>
In-Reply-To: <64156@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#issuecomment-508565937
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think I'm close. (Thanks for rebuilding :))
```
    Start 1: yder_test
1/1 Test #1: yder_test ........................Child aborted***Exception:   0.00 sec
dyld: Library not loaded: libyder.1.4.dylib
  Referenced from: /tmp/nix-build-yder-1.4.6.drv-0/source/build/yder_test
  Reason: image not found
0% tests passed, 1 tests failed out of 1
```
Don't know why it works on Linux but not all libraries are linked to the test binary.
