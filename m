From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etc: remove obsolete directories
Date: Mon, 25 Jul 2016 11:54:56 +0000
Message-ID: <17042.c234933171@nixpkgs.nixlore.dev>
In-Reply-To: <17042@nixpkgs.nixlore.dev>
References: <17042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17042#issuecomment-234933171
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get very afraid when I see calls to `rmtree`. Somebody should carefully review this for correctness.
