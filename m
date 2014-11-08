From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Sat, 08 Nov 2014 00:37:08 +0000
Message-ID: <4881.c62236137@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62236137
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just finished trying to rebuild without it on master and got the same error again:

```
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-distributed-process-platform-ghc7.8.3-0.1.0-shared.drv-0/Main.o )

Setup.hs:2:1: parse error on input ‘>’
builder for `/nix/store/7nk7y2xiiqdz0w0b0r970fg8rwqfn26r-haskell-distributed-process-platform-ghc7.8.3-0.1.0-shared.drv' failed with exit code 1
error: build of `/nix/store/7nk7y2xiiqdz0w0b0r970fg8rwqfn26r-haskell-distributed-process-platform-ghc7.8.3-0.1.0-shared.drv' failed
```

I'll wait until your comment; maybe you have better ideas than to `rm`?
