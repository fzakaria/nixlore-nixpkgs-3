From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 16:56:57 +0000
Message-ID: <2020.c38709625@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38709625
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think the only issue regarding patent encumbered code is that NixOS may get into a legal dispute if it distributes patent encumbered code. My proposed solution obviously solves this problem (and would be an exception to Hydra distributing only closed sets).

> How would this allow to get people a patent-free setup?

If anyone wants or needs to avoid the patent encumbered code, he can still override the flags and rebuild (and/or use the LD hacks people currently use to enable the encumbered code). But I believe only a minority of NixOS users want a patent free setup, and it doesn't make sense to support the minority better than the majority (by providing patent-free builds but not patent-encumbered builds).
