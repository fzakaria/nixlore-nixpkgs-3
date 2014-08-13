From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Wed, 13 Aug 2014 07:18:29 +0000
Message-ID: <2129.c52017218@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-52017218
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i686 should be disabled for this component.

Intel supports TXT for 32-bit, but all processors that support TXT must
support x86-64, so that's probably why tboot isn't 32-bit clean.

On Tue, Aug 12, 2014 at 11:19 PM, Vladimír Čunát notifications@github.com
wrote:

> Hmm, tboot fails on i686-linux. Any ideas? Or just try to update? (Or
> rather noone interested, it seems from how long this was lying here...)
> 
> http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.tboot.i686-linux
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-51979058.
