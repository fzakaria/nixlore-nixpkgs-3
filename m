From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 13:36:00 +0000
Message-ID: <5099.c64194096@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64194096
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah,  sorry for bothering,  I've overlooked that. I'll continue the journey and if I manage to improve experience for things like that,  I'll share here. I want to assess difficulty of making changes like that and maybe simplify things for the future if I can. Would you consider further PRs / ideas or is this an unsupported by design thing? 

24 ноября 2014 г. 15:46:26 GMT+03:00, Peter Simons notifications@github.com пишет:

> Configure the `distributive` build with `--enable-tests`. The test
> suite depends on `doctest` which depends on `ghc` which depends on
> `transformers`.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64189034

## 

Nikolay.
