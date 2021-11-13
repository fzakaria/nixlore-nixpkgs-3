From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building unfreeRedistributable Packages
Date: Sat, 13 Nov 2021 15:10:07 +0000
Message-ID: <83884.c968083336@nixpkgs.nixlore.dev>
In-Reply-To: <83884@nixpkgs.nixlore.dev>
References: <83884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-968083336
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redistributable is now a thing

```
nix-repl> lib.licenses.free
{ deprecated = false; free = true; fullName = "Unspecified free software license"; redistributable = true; shortName = "free"; }

nix-repl> lib.licenses.free.redistributable
true
```

Hydra building and caching redistributable unfree things is still pending
