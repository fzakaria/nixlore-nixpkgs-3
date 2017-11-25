From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 11:16:09 +0000
Message-ID: <31884.c346934275@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346934275
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst on every platform there are packages that assert (in different ways, too) that this platform is not suitable. Acknowledging this explicitly means that there won't be reports of random exotic packages creating hard-to-understand failures.

Why enumerating the attribute names, then `tryEval` on getting every attribute, and possibly some recursion won't work?
