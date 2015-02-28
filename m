From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Sat, 28 Feb 2015 10:13:14 +0000
Message-ID: <6594.c76520161@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76520161
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-( then there's no solution?

How about trying all attributes that have the given name as a substring?

On Sat, Feb 28, 2015, 9:37 AM Vladimír Čunát notifications@github.com
wrote:

> @wmertens https://github.com/wmertens: that would break the same-name
> priority semantics we had until now.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76517276.
