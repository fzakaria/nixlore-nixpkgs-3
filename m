From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.spark_parser: 1.8.7 -> 1.8.9
Date: Tue, 20 Aug 2019 21:43:02 +0000
Message-ID: <67123.r277457639@nixpkgs.nixlore.dev>
In-Reply-To: <67123@nixpkgs.nixlore.dev>
References: <67123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67123#pullrequestreview-277457639
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[4 built (1 failed), 3 copied (2.2 MiB), 1.2 MiB DL]
error: build of '/nix/store/gp72d07rgvlkcvbrqhkixgcz35xpbhn2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67123
1 package failed to build:
python37Packages.uncompyle6

3 package were build:
python27Packages.spark_parser python27Packages.uncompyle6 python37Packages.spark_parser
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
