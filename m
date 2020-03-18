From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: update dependency list
Date: Wed, 18 Mar 2020 13:37:00 +0000
Message-ID: <82823.r376868452@nixpkgs.nixlore.dev>
In-Reply-To: <82823@nixpkgs.nixlore.dev>
References: <82823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82823#pullrequestreview-376868452
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It builds! License is correct. I was wondering why this builds without `Crypt::SSLeay` and that dependecy was removed in upstream in previous version: https://github.com/bestpractical/rt/commit/c567d147a9e5ebc4045c5e4c009094db1069529b

Result of `nixpkgs-review pr 82823` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- rt

Reviewed-by: mmilata <mmilata@users.noreply.github.com>
