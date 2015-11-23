From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Mon, 23 Nov 2015 20:31:01 +0000
Message-ID: <11001.c159055140@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-159055140
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OSX sandbox profile we were using enabled localhost networking too, so
that shouldn't break.

On Mon, Nov 23, 2015 at 9:29 PM, Shea Levy notifications@github.com wrote:

> @pikajude https://github.com/pikajude @edolstra
> https://github.com/edolstra I think Linux chroot enables localhost
> networking, right? Is that all urllib3 needs?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-159054846.
