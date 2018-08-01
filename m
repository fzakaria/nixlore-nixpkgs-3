From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/mingw coreutils
Date: Wed, 01 Aug 2018 01:51:44 +0000
Message-ID: <43710.c409422607@nixpkgs.nixlore.dev>
In-Reply-To: <43710@nixpkgs.nixlore.dev>
References: <43710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43710#issuecomment-409422607
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman Did you ever run into this bug:

```
libraries/Win32/ghc.mk:4: libraries/Win32/dist-install/build/.depend-v-p.haskell: No such file or directory
make[1]: *** [libraries/Win32/ghc.mk:4: libraries/Win32/dist-install/build/Graphics/Win32/GDI/Types.hs] Error 1
```

? Here is the build:

https://hydra.nixos.org/build/78166084
