From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 12:30:28 +0000
Message-ID: <48733.r166906308@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#pullrequestreview-166906308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I expect build-id to be OK.  It has the disadvantage of being non-determinstic IIRC, but I can't see any possible adverse effects for our users.  /cc @corngood who looked deeper into the caches anyway.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
