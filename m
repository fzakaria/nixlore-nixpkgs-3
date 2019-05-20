From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pplatex- tex error pretty printer
Date: Mon, 20 May 2019 06:39:39 +0000
Message-ID: <60666.c493857166@nixpkgs.nixlore.dev>
In-Reply-To: <60666@nixpkgs.nixlore.dev>
References: <60666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60666#issuecomment-493857166
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, the approach you mention doesn't scale. True some steps might be faster for seasoned developers/maintainers but even if they are 10 times faster, if everyone discharges the work on these people then work adds up.

> if I an do the initial hard part, then it doesn't take anyone long to do final fixups

depends but most of the time the final fixups take longer than the initial part I would say, otherwise we wouldn't have > 1000 PRs waiting for merge. It's easy to get something going but the devil is in the details as they say.
