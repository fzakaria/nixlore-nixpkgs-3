From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 17:36:13 +0000
Message-ID: <50835.c441092141@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441092141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=d7a92d51-43c2-4aa7-8d91-be733a44dbac)

Attempted: go_1_11

Partial log (click to expand)
```
cannot link '/nix/store/.links/1qiw99r6846zcz7n92v90ihwd1fw54c325cmxip35899d2bvhiqp' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/ff/ff540062b0cbec72f2d8d03011dcb4bbbd88b0d88574cd8c244e1c7f086542c6-d': No space left on device
cannot link '/nix/store/.links/0532pxpchmh4l0ljbafdgm2hlm8jrmd6lyp6mmzsv8iaw4k35fxw' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/3c/3ce4293466601493d750ba25ad4bdd40ac712b80d49f850af7c2d2bc122eacc9-d': No space left on device
cannot link '/nix/store/.links/0vqnm49a7r4j5z8hixyhyp0xii80k19frp8zxscj0d94mqmihdlk' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/78/78cea82d44bddf1deac23d04959c4b0e81db6528b978f6239b57c1ad6ab18636-a': No space left on device
cannot link '/nix/store/.links/085f59rlwgp5q5smwcknnqkfwb9risq4ilijl6hqhwazq09ra5z9' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/d1/d138e0999f31f69920492629e5b73cf17363da82fb8171e138edab40c376089f-a': No space left on device
cannot link '/nix/store/.links/0ncgq2h07pnni6575k941v0gz3kybvy3vy15mxs3wxyiz2j3hj4x' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/94/9436a486609cbccc4a7ddfa38a0d6e9f2fc71362584d7f3a3f9e3644accd4928-a': No space left on device
cannot link '/nix/store/.links/1fz5af1i5s6qqhp0mysz31ylnj0p97p68pgfb0xg402varyi5rl8' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/45/45aa439d9cd7312eb82a0dd73d4d0242213684937607a4207d3f48c04936aa29-a': No space left on device
cannot link '/nix/store/.links/1s3dbwgn58ii0ig8ag0zca6hp8m39k8c9chla1zpcj2al0ard4hb' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/24/242e4e36671d50132ee67deb4a3c44ac04d08a9bcdeadb7e94023238272a5827-a': No space left on device
cannot link '/nix/store/.links/07a71hc1kdmc9xxk4hy8i9wnxwnhnssx59jpjqs2pmm493fclgfk' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/26/269912b0e1f0105d3304d6d9c6d76296e279b47cc3f620f5ec8340fcf1cc3e79-a': No space left on device
cannot link '/nix/store/.links/17w6ynl3fass0cn16a87k2zm8sy5bh6k2fmpx03r2a8sh1cl8cwn' to '/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2/share/go/pkg/obj/go-build/db/dbd92e5fd29233bf2729cd73e0c3c6a40abd1d8fc78a431ebf1bb6b95e4e07c2-d': No space left on device
/nix/store/2n7dhc0sy29lkfajln3g7apnnzhw2g14-go-1.11.2
```
