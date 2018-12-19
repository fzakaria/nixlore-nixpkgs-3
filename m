From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Wed, 19 Dec 2018 19:11:52 +0000
Message-ID: <52439.c448710702@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448710702
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying now with `openblas-0.3.4`.
>
> Doesn't help: The tests hang for 15 hours already at 100%

I forgot to mention: That one succeeds past the linker step where we usually get the segfault:

```
[3 of 3] Compiling Main             ( doc/images.hs, dist/build/doc-images-opencv/doc-images-opencv-tmp/Main.o )
Linking dist/build/doc-images-opencv/doc-images-opencv ...
Preprocessing benchmark 'bench-opencv' for opencv-0.0.2.1..
...
```
