From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Sat, 05 Apr 2014 14:41:43 +0000
Message-ID: <2111.c39640186@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39640186
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti:

http://en.wikipedia.org/wiki/SSE2

Wikipedia says that there is some increase, but in some cases it may not be significant.  I don't have concrete measurements.  Even less so specifically for haskell.  On the other hand, I'd really like to get rid of the excess precision problem, that currently causes inaccuracies compared to amd64 in the math-functions package (maybe elsewhere too, every haskeller nowadays seem to be using and testing amd64 only :( ).
