From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 17:35:29 +0000
Message-ID: <41499.c395151952@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395151952
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouln't change since I've not touched llvm. I've looked at the patches but nothing seems to relate to python/sysctl. You could try disabling all the pachets (from file all-packags.nix line 6682 on), compile llmv6, if it works enable one more and check again.
