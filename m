From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura-pdf-poppler: fix source url
Date: Sat, 06 Jul 2019 03:25:56 +0000
Message-ID: <64338.r258575436@nixpkgs.nixlore.dev>
In-Reply-To: <64338@nixpkgs.nixlore.dev>
References: <64338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64338#pullrequestreview-258575436
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that the latency for the regular site is pretty bad and git is quite good.
It still builds fine - haven't tested it though.

The hash changed because it's a different compression format xz -> gz.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
