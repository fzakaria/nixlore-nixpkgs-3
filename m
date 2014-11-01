From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document likely breakage when people update the kernel.
Date: Sat, 01 Nov 2014 20:12:47 +0000
Message-ID: <4759.c61381542@nixpkgs.nixlore.dev>
In-Reply-To: <4759@nixpkgs.nixlore.dev>
References: <4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61381542
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that is an issue,  but I have always found that the patch is
available when I unbreak the grsec kernel. I am guessing we're talking
hours or a day before it is released.

But a separate derivation solves this so why not.
On Nov 1, 2014 8:10 PM, "lethalman" notifications@github.com wrote:

> @alexanderkjeldaas https://github.com/alexanderkjeldaas that's why I
> suggested to let grsec use a specific kernel derivation, and let the other
> kernels be updated indipendently.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61379446.
