From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Numerical computing overhaul
Date: Thu, 04 Jun 2015 23:09:31 +0000
Message-ID: <8182.c109085464@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182#issuecomment-109085464
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention, regarding Julia:
I also generalized the architecture settings. The `i686-linux` build now works, and `x86_64-darwin` should also work (but I can't test it). I also generalized the JIT target because the `x86_64-linux` build wouldn't work on pre-Bulldozer AMD CPUs. I think the Hydra builds should be more compatible than that.
