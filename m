From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pip-tools: 4.2.0 -> 4.3.0
Date: Fri, 29 Nov 2019 17:20:29 +0000
Message-ID: <74577.c559849350@nixpkgs.nixlore.dev>
In-Reply-To: <74577@nixpkgs.nixlore.dev>
References: <74577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74577#issuecomment-559849350
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Thanks for catching that, updated.

I'll also note that some `pip` commands are currently broken when working with source distributions. I've opened a PR at https://github.com/NixOS/nixpkgs/pull/74651 to fix that. Until that's fixed, you'll see failures when using `pip-tool` to manage source distributions, but they're caused by `pip` rather than `pip-tools` itself.
