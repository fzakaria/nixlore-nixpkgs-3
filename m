From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: implement `config.permittedUnfreePackages`
Date: Mon, 06 Aug 2018 15:53:09 +0000
Message-ID: <44518.c410756414@nixpkgs.nixlore.dev>
In-Reply-To: <44518@nixpkgs.nixlore.dev>
References: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518#issuecomment-410756414
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, in fact it does exactly that behind the scenes. But, IMHO, exposing a predicate to normal users is meh. "Set `config.whatever` to a function satisfying such and such properties" is meh remediation recipe compared to "Add this value to that list".
