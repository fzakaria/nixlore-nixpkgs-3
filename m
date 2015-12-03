From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: compile without profiling
Date: Thu, 03 Dec 2015 11:05:38 +0000
Message-ID: <11416.c161599867@nixpkgs.nixlore.dev>
In-Reply-To: <11416@nixpkgs.nixlore.dev>
References: <11416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11416#issuecomment-161599867
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to mention:
With this flag, jackd creates profiling files in lot's of random dirs.
Also @rgareus recommends to build without.

So please also merge this with 15.09.

PS: the failed travis looks like a fluke, no?
