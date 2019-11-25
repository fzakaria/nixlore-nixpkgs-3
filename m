From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8: 19.1.1 -> 19.2.1
Date: Mon, 25 Nov 2019 22:21:57 +0000
Message-ID: <72331.c558366970@nixpkgs.nixlore.dev>
In-Reply-To: <72331@nixpkgs.nixlore.dev>
References: <72331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72331#issuecomment-558366970
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @d-goldin

strange thing just happened, linux timed out, not surprising. But so did Darwin too, but I guess Darwin wasn't behaving well to the stop sign ( so it's still running, and realistically, it will run for another 4-6 Hours).

```
building of '/nix/store/xsx87x54cshn80i7560wgzqww80y8nga-llvm-7.1.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5379f0fgblwbi0cpigdb5sf2cd441q3l-compiler-rt-7.1.0.drv': 1 dependencies couldn't be built
[ 25%] Building CXX object lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/Internalize.cpp.o
```

is this expected?

ADDED: Darwin timed out as well. So I guess ofborg isn't of much use here.
