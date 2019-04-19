From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.converge: optimise
Date: Fri, 19 Apr 2019 13:35:01 +0000
Message-ID: <59777.c484898114@nixpkgs.nixlore.dev>
In-Reply-To: <59777@nixpkgs.nixlore.dev>
References: <59777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59777#issuecomment-484898114
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for `converge`? Iterating until convergence sounds like the sort of thing we should *not* be doing in Nixpkgs (it's slow and memory-hungry enough as is).
