From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker limit workaround on Darwin causes buildEnv environments to conflict
Date: Mon, 08 May 2017 22:19:49 +0000
Message-ID: <25627.c300007196@nixpkgs.nixlore.dev>
In-Reply-To: <25627@nixpkgs.nixlore.dev>
References: <25627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25627#issuecomment-300007196
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that using this throughout my configuration provides a workaround:

```
    (haskell.lib.justStaticExecutables haskellPackages.bench)
```
