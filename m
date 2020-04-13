From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zig: upgrade to 0.6.0
Date: Mon, 13 Apr 2020 23:24:24 +0000
Message-ID: <85183.r392504069@nixpkgs.nixlore.dev>
In-Reply-To: <85183@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183#pullrequestreview-392504069
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `ldd $(which zig)` also shows `LLVMPolly.so`, so my suggestion doesn't appear to have screwed anything up ^^. Built and ran the "Hello World" example just fine.

```
[5 built, 10 copied (907.4 MiB), 119.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/85183
1 package built:
zig
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
