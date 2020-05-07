From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build SciPy with lapack-reference
Date: Thu, 07 May 2020 21:54:05 +0000
Message-ID: <86613.c625516409@nixpkgs.nixlore.dev>
In-Reply-To: <86613@nixpkgs.nixlore.dev>
References: <86613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86613#issuecomment-625516409
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about this! I thought I was testing the lapack-reference case, but for some reason not in scipy/numpy. The issue is that the section we set in site.cfg is not the same as what numpy expects. Adding a lapack/blas section covers this case.
> 
> This should be fixed in #87220.

Awesome!
