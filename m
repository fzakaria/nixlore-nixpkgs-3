From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 22:38:17 +0000
Message-ID: <50342.c438845493@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438845493
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's probably best if ofborg does what Hydra does (i.e. pass a `nixpkgs` argument).
