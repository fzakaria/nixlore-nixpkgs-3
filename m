From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 12:22:53 +0000
Message-ID: <50835.c440254898@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440254898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=a0fd7643-19c3-4a70-b047-7ed261c5658a)

Attempted: go_1_11

Partial log (click to expand)
```
cannot link '/nix/store/.links/04ksqdqb0gib4kb7n8sq281s2dwh2ynjgsyq3aizvs69r9l27dc1' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/2b/2b2832799c83b43c48a061e74a02151b52da4c856f9f3c179902aa5c78ab1b2a-a': No space left on device
cannot link '/nix/store/.links/06zzwgvhnxjxglik9wfwnz6p6pw261f7fdp5y5bvnq8myfgzlrdf' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/05/050b7eadf2064d3ba02e2f048240142ab39a72d112071e7d6390b6dbfa9dae46-a': No space left on device
cannot link '/nix/store/.links/0v971q3zcx8w2xdcm5lacbwjy99nshijs62lcis73wlvn3lfyd3r' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/de/deb4480616e487ff6ecc4556b89e9974f4749c21cc15d6f4257b2bf4ffe8c6fa-d': No space left on device
cannot link '/nix/store/.links/0gyg4i9mzjd6ycwvjscyjhyzr871s08l6i0g7j5cmn1hr0axxp2h' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/8a/8a2f766935ef46a16f6be5faff7e8a4d67c5a3087ad675e3daa3b963231f2c38-a': No space left on device
cannot link '/nix/store/.links/0nkpj47aby14ziqn8wvr0zgajr55r4s8q9djh8p77favqqiqrw49' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/61/61a8503557eacbdc0f98a18d291f94889cea0b05a2f530db949dfcbabf534fbd-a': No space left on device
cannot link '/nix/store/.links/0kkm4508vqm3j435md95hrvf5s2s0hdaazzm9g94qbjpa4yfslw4' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/b2/b2583fa61637a0ecc9974620752e15db3305deeb8ce2974a97895e3bdfe23df9-a': No space left on device
cannot link '/nix/store/.links/1i1jgv0bzxm4a9p5pr93ni6gfpm4pgh8las5v57bgsl6234q2365' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/01/01815e62f86fc35631cba5c6dcaa8253114d7729dc4eef450f0ec1857f505076-d': No space left on device
cannot link '/nix/store/.links/0hdyfhjfl2wrman4albznhmsyip5cf1w1zwkr9mfk98519aqvlfw' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/26/26cca724b4fc656e17259e9b0ff4b7b695bb1e014b9632936fd569ffede9e9bb-a': No space left on device
cannot link '/nix/store/.links/07d70fy249d2iwgd8lwffwr6yiazd51ihfmky481p2nk0ldhadka' to '/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11/share/go/pkg/obj/go-build/26/26f6a21815ef3bed90d41fdafb0c82270b2680160cb04ccb83f596a28fb55b8e-a': No space left on device
/nix/store/p322fbg8sv7955m0m9az7gnna1a96abx-go-1.11
```
