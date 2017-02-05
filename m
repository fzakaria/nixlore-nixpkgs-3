From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Sun, 05 Feb 2017 17:21:13 +0000
Message-ID: <22285.c277533989@nixpkgs.nixlore.dev>
In-Reply-To: <22285@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#issuecomment-277533989
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub looks like im getting this on using autoreconfHook:

> ./configure: line 18537: syntax error near unexpected token `PTHREAD_OK=true,PTHREAD_OK=false'
> ./configure: line 18537: `ACX_PTHREAD(PTHREAD_OK=true,PTHREAD_OK=false)'

i left it commented in code to show how this was generated.
