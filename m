From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 27 and nss 3.15.4
Date: Mon, 10 Feb 2014 09:17:01 +0000
Message-ID: <1699.c34611817@nixpkgs.nixlore.dev>
In-Reply-To: <1699@nixpkgs.nixlore.dev>
References: <1699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1699#issuecomment-34611817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to re-build the failing derivation, and it did build for me (i686, though not chrooted machine). Thus, it could be some parallel-build problem. We'll see if it happens again; until then I see little sense in investigating deeper.

BTW, I do hate we're forced to restart builds on Hydra by changing derivations.
