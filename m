From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add support for frameworks
Date: Fri, 15 Jun 2018 00:19:33 +0000
Message-ID: <41914.c397476350@nixpkgs.nixlore.dev>
In-Reply-To: <41914@nixpkgs.nixlore.dev>
References: <41914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41914#issuecomment-397476350
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible a lot of the packages' build definitions will call `CC` to link instead of `LD`, and `NIX_CFLAGS_COMPILE` has those flags.
