From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: 3.3.6-pl1 -> 3.3.7
Date: Fri, 08 Dec 2017 21:46:24 +0000
Message-ID: <32476.c350380189@nixpkgs.nixlore.dev>
In-Reply-To: <32476@nixpkgs.nixlore.dev>
References: <32476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32476#issuecomment-350380189
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is two things: 1. it runs builds (by request, ie: `@grahamcofborg build foobar` will have it build foobar and report the results.) the second is it automatically runs eval checks ... but I was a dinkus and accidentally ran a beta version which marked all your PRs as broken :) `eval` can / does run on every PR ,regardless of mass rebuild status.
