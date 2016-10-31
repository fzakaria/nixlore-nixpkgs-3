From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Mon, 31 Oct 2016 18:05:53 +0000
Message-ID: <19670.c257372127@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670#issuecomment-257372127
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we even remove this type completely instead of making it deprecated.
I see only 4 uses in NixOS.
