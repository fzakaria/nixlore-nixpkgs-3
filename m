From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Sat, 24 Nov 2018 11:04:30 +0000
Message-ID: <50835.c441359764@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441359764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=7af9e91a-696d-477d-b257-7eac9d501ae0)

Attempted: go_1_11

Partial log (click to expand)
```
cannot link '/nix/store/.links/1jchy1jmkdq6my7vcmnk56x00q2bbm4s1mip4n4scay8bigi19wh' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/fb/fbb0eda0c454d8d2f780469cb2fb6235675cf4cb345ab9d44b69c4672373a43f-a': No space left on device
cannot link '/nix/store/.links/0mw627aj6sy7aj8wf1sin64rwh8xqa0061z3s0874r4ykyajclc2' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/83/83e1cd4a716131e1ca2fa2f2787ed592968ac88f3884aa833b83cb0cd6be0499-a': No space left on device
cannot link '/nix/store/.links/09yiihsb5842cis12pca6lsn3lai20dskrlmll0chmavnr97ncg5' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/0c/0c179afb59aac0c7d9a73725509c78d875b9b3056e218cb4e90ea181e09996a9-a': No space left on device
cannot link '/nix/store/.links/0gqvw9a637j62qb6jgy5vgn3mwprzfdv5729dhk2d9r2gydbhbb7' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/dd/dd5b4f8fe28c29093f687225652120b8f42cf10de99388ad6989dc7c62fa8e56-a': No space left on device
cannot link '/nix/store/.links/1qiw99r6846zcz7n92v90ihwd1fw54c325cmxip35899d2bvhiqp' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/ff/ff540062b0cbec72f2d8d03011dcb4bbbd88b0d88574cd8c244e1c7f086542c6-d': No space left on device
cannot link '/nix/store/.links/1cibh2s3nlx8yr15j5sllf75jpqlz4jbqpl7wljhw24ivfw5am5v' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/be/beeb2facd4d3fb8710f66c10b57e07475cebb24d632d886e2ff8ec3f0e529e59-a': No space left on device
cannot link '/nix/store/.links/1v6ybr5sr4wn1q3ycjfxn7rji7c0h7kq4byjp6xd3w34gmflsm9x' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/be/be9fa9ffb4812fc1d2d5a0930712aefc38b19a94afbbf14c55a9daec060963e6-a': No space left on device
cannot link '/nix/store/.links/1hkfwc6i8890s7am7pgvaaipjlq4vxzcsvbvn6bsv6v3f250cfkw' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/97/9781425a9515ae564fc48178f8ae0bd6451cee09acb8fca0da6dcc96ff8c3c38-a': No space left on device
cannot link '/nix/store/.links/17w6ynl3fass0cn16a87k2zm8sy5bh6k2fmpx03r2a8sh1cl8cwn' to '/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2/share/go/pkg/obj/go-build/db/dbd92e5fd29233bf2729cd73e0c3c6a40abd1d8fc78a431ebf1bb6b95e4e07c2-d': No space left on device
/nix/store/6wh20fc34r5kdb82ni53r2lmg9bb8k70-go-1.11.2
```
