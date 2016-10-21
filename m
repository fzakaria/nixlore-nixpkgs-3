From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Fri, 21 Oct 2016 04:40:52 +0000
Message-ID: <19670.c255292049@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-255292049
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then, IMO turning these options in `listOf` and explicitely declare singleton lists would be cleaner.

Having 2 different option types doing almost the same thing can be confusing. (I suppose unmergeable single values in the original code was on purpose)

Let's wait and see what others think.
