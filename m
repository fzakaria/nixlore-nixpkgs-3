From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtetrinet: init at 0.7.11
Date: Thu, 16 Nov 2017 02:56:32 +0000
Message-ID: <31688.c344800223@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688#issuecomment-344800223
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I put a line break in the argument list because the [manual](https://nixos.org/nixpkgs/manual/#sec-syntax) says

> Function formal arguments are written as:

>     { arg1, arg2, arg3 }:

> but if they don't fit on one line they're written as:

>     { arg1, arg2, arg3
>     , arg4, ...
>     , # Some comment...
>       argN
>     }:

It doesn't say how many characters consistutes "one line," so I guessed 80. Is that wrong? I'll PR to update the docs if I can find out what the correct style is.
