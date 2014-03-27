From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zotero 4.0.19
Date: Thu, 27 Mar 2014 21:47:51 +0000
Message-ID: <2043.c38865004@nixpkgs.nixlore.dev>
In-Reply-To: <2043@nixpkgs.nixlore.dev>
References: <2043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2043#issuecomment-38865004
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know I could do that, thanks!

Regarding the simplifications you made: is it not necessary to have bash and xulrunner in buildInputs? What stops them from being garbage-collected?
