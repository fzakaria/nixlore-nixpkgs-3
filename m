From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Thu, 01 Dec 2016 15:27:29 +0000
Message-ID: <20836.c264202748@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-264202748
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the ideas i got is we could use signed commits and have public keys of maintainers in `maintainers.nix`. A bot would monitor signed commits and check if changed packages are maintained by the user that commited a change. Online merges would only be accepted if a maintainer or a few maintainers(if multiple would be required by package metadata) would comment with something like @merge The only exception would be superusers like @domenkozar @edolstra and some others. I would be prepared to code such a bot, but i would like to discuss other possible solutions.
