From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 08 Feb 2016 22:37:44 +0000
Message-ID: <7701.c181603663@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-181603663
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running on `closure-size` on my development laptop for what, a month now?  My experience has indeed been that mostly everything works, modulo isolated package build failures (haven't seen any run-time failures yet).  And yes, still missing those bash man pages..

And yes, forgot to mention -- I don't use binary caches.
