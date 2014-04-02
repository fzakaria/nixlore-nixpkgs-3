From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 18:39:18 +0000
Message-ID: <2111.c39367295@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39367295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's good to have that haskell-wide. Technically, i686 doesn't imply any version of sse at all.
