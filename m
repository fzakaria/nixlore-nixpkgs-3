From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document likely breakage when people update the kernel.
Date: Sat, 01 Nov 2014 16:31:05 +0000
Message-ID: <4759.c61373799@nixpkgs.nixlore.dev>
In-Reply-To: <4759@nixpkgs.nixlore.dev>
References: <4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61373799
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading the kernel is just flipping a bit.
Updating the kernel and grsec involves visiting the grsec website.

It is a bit more work, but not rocket science.

Alexander

On Sat, Nov 1, 2014 at 12:54 PM, lethalman notifications@github.com wrote:

> Can't grsecurity just point to its own kernel? So that updates to the
> normal kernel does not affect grsecurity kernel in any way.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61365884.
