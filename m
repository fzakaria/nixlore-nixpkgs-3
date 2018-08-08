From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.6.335
Date: Wed, 08 Aug 2018 02:55:16 +0000
Message-ID: <37344.c411267571@nixpkgs.nixlore.dev>
In-Reply-To: <37344@nixpkgs.nixlore.dev>
References: <37344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37344#issuecomment-411267571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37344&attempt_id=6736debd-4b49-489b-908f-f88dbd6c0384)

Attempted: eventstore

Partial log (click to expand)
```
    v8::TryCatch try_catch;
                 ^~~~~~~~~
In file included from stdafx.h:16:0,
                 from js1.cpp:4:
/nix/store/0fa2ipbkgx6a5333bx05gqs8svr6ymk2-v8-6.6.335/include/v8.h:8281:12: note: candidate: v8::TryCatch::TryCatch(v8::Isolate*)
   explicit TryCatch(Isolate* isolate);
            ^~~~~~~~
/nix/store/0fa2ipbkgx6a5333bx05gqs8svr6ymk2-v8-6.6.335/include/v8.h:8281:12: note:   candidate expects 1 argument, 0 provided
builder for '/nix/store/8ipzpjzq5bcq1nqfbmjb877qx0w6wn5r-EventStore-4.1.1.drv' failed with exit code 1
error: build of '/nix/store/8ipzpjzq5bcq1nqfbmjb877qx0w6wn5r-EventStore-4.1.1.drv' failed
```
