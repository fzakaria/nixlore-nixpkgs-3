From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Tue, 13 Apr 2021 14:58:23 +0000
Message-ID: <84446.c818804235@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-818804235
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No example, but something like:

- take the config attr set
- remove all 'known' attrs (sites, webserver)
- for each remaining attr spit a warning on evaluation

On Tue, Apr 13, 2021, 10:22 PM Jean-Philippe Braun ***@***.***>
wrote:

> @expipiplus1 <https://github.com/expipiplus1> do you have something in
> mind where this has already be done ?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-818776163>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXDGO2RFWWD26MMN46TTIRHRFANCNFSM4MCA4RTA>
> .
>
