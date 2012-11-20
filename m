From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 20 Nov 2012 21:42:56 +0000
Message-ID: <185.c10574492@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10574492
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually circular dependencies will become a problem after this change. i was working on python branch of @chaoflow -> 
https://github.com/chaoflow/nixpkgs/tree/python

maybe we could also merge those changes in.
