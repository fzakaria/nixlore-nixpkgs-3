From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Thu, 26 May 2016 07:34:02 +0000
Message-ID: <15339.c221798526@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-221798526
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the remaining issues:
- does not fail when the prefix is a single file (i.e. use `return 0` instead of bare `return`)
- documented avr-gcc dontStripList.
- really print a null-terminated string in bash (ouch!).

Could it be the last iteration? I hope so :-).
