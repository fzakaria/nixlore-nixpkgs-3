From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Tue, 04 Jun 2019 13:04:54 +0000
Message-ID: <62256.c498662819@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498662819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to move this forward is to introduce a `dune = dune_1_10;` and a `dune_1_9` and then use the old dune for packages that require it.
