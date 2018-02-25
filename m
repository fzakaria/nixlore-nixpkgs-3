From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix gcc 7.3 support
Date: Sun, 25 Feb 2018 00:17:41 +0000
Message-ID: <35420.c368271107@nixpkgs.nixlore.dev>
In-Reply-To: <35420@nixpkgs.nixlore.dev>
References: <35420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35420#issuecomment-368271107
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be using /tmp, for example on NixOS. Set TMPDIR. I would prefer a tagged version. I don't really know anything about this package, I was merely listed as maintainer so I could receive updates when new versions came out upstream from a monitoring tool we had so I can't offer much insight into any specifics.
