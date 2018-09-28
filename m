From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Deprecate `overrideScope` in lieu of `overrideScope'` taking arguments in the conventional order
Date: Fri, 28 Sep 2018 14:58:11 +0000
Message-ID: <47238.c425463356@nixpkgs.nixlore.dev>
In-Reply-To: <47238@nixpkgs.nixlore.dev>
References: <47238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47238#issuecomment-425463356
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the warning message used here: 
```
"`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: self: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
```

Is it supposed say, "Do `overrideScope' (self: super: { ... })`"?
