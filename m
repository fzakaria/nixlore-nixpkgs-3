From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 14:23:15 +0000
Message-ID: <34842.c364755194@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-364755194
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation of meta is fixed. 

> ... but I'm personally not yet sure that this is a good approach. For example, we're growing per-package resources needed for evaluation all the time, and growing the number of packages as well. Evaluation is something we do really often, even if it's typically partial.

This may indeed require additional resources. I would have to test whether it is anything significant. I do think we should have this information available. An alternative would be to simply list the different fields instead of computing them as is done now.
