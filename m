From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 20
Date: Thu, 02 Feb 2017 14:29:14 +0000
Message-ID: <22342.c276972275@nixpkgs.nixlore.dev>
In-Reply-To: <22342@nixpkgs.nixlore.dev>
References: <22342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22342#issuecomment-276972275
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bachp did we manage to get ansible merged for master?

@grahamc, yes we did.

> ruby gem archive-tar-minitar is vulnerable to directory traversal attacks

I'll fork it now, apply the fix from debian and reference that as a test for fpm. Assuming that works, we can apply the same fix to the other ruby packages.
