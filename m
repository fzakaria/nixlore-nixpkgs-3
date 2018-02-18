From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Sun, 18 Feb 2018 22:36:47 +0000
Message-ID: <35142.c366554443@nixpkgs.nixlore.dev>
In-Reply-To: <35142@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#issuecomment-366554443
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `darwin` tag is added if these paths are touched: https://github.com/NixOS/ofborg/blob/released/config.public.json#L46-L48 which is obviously not sufficient. We may want to remove the darwin tagger for now, before making a smarter tagger for  it.
