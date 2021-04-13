From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Tue, 13 Apr 2021 13:56:38 +0000
Message-ID: <84446.c818756835@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-818756835
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to watch for additional attrs in the config and warn
that next version these will not work and will have to go in the "sites"
attr.

On Tue, Apr 13, 2021, 9:27 PM Aaron Andersen ***@***.***>
wrote:

> I'm sorry, I forgot this actually left httpd support around... I thought
> it replaced, not added.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-818735205>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXC7UA43GE5CCXXFRRLTIRBEXANCNFSM4MCA4RTA>
> .
>
