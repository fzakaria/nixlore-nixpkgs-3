From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Fri, 21 Oct 2016 04:05:54 +0000
Message-ID: <19670.c255288837@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-255288837
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well that issue is about loaOf, not loeOf.

Oops, my bad.

> While loeOf is also there to support backwards compatibility, this PR addresses the mergability problem.

Does this PR just turn `loeOf` into a `listOf` where you can set a single value without using `singleton`?
