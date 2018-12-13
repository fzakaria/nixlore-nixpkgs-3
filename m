From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: update CRAN package set
Date: Thu, 13 Dec 2018 17:08:14 +0000
Message-ID: <51916.c447046336@nixpkgs.nixlore.dev>
In-Reply-To: <51916@nixpkgs.nixlore.dev>
References: <51916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51916#issuecomment-447046336
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that makes sense. 

I don't think it would be very hard to come up with a reasonable whitelist. Perhaps the tidyverse + the X number of packages that have the highest number of reverse dependencies? Perhaps a few select others too based on the amount of compile time? `rstan` is one package (for me) that is annoying to compile locally because of the amount of time it takes.
