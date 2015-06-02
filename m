From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Tue, 02 Jun 2015 09:30:19 +0000
Message-ID: <7835.c107885509@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-107885509
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @nbp. Can you please explain why we need `importArgs`? It strikes me as a really ugly hack that I'd hate to see in a stable release (because then we'll be stuck with it forever).
