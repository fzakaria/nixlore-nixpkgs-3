From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: Provide alternate URL
Date: Fri, 23 Jun 2017 15:21:39 +0000
Message-ID: <26771.c310694662@nixpkgs.nixlore.dev>
In-Reply-To: <26771@nixpkgs.nixlore.dev>
References: <26771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26771#issuecomment-310694662
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, Travis seems to be failing for completely unrelated reasons.
```
  File "/nix/store/w1yi5dklak5h496k4b470y4xd3i1p1qx-nox-0.0.5/lib/python3.6/site-packages/nox/cache.py", line 1, in <module>
    from dogpile.cache import make_region
ModuleNotFoundError: No module named 'dogpile.cache'
```
I'll try rebasing?
