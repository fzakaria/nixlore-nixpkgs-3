From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 12:16:05 +0000
Message-ID: <52255.c447638421@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447638421
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does `grahamcofborg-eval` say

```
evaluation aborted with the following error message: 'cannot find attribute `haskell.compiler.dwarf.ghc844''
```

? I can `nix-instantiate` that on my machine on this PR.
