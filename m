From: "Keyruu" <Keyruu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-proxy: 0.13.0 -> 0.13.3
Date: Sat, 26 Dec 2026 11:07:43 +0000
Message-ID: <599374.c8091480749@nixpkgs.nixlore.dev>
In-Reply-To: <599374@nixpkgs.nixlore.dev>
References: <599374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599374#issuecomment-8091480749
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up! I'd like to keep this one at 0.13.3 so it can be backported as a security fix. 0.15 adds new features, which doesn't really fit a stable backport. I'll open a separate PR for 0.15.x on master once this one is merged.
