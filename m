From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 09:16:40 +0000
Message-ID: <85136.c620484662@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-620484662
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it makes sense to reference binutils to get ar.
> Does cabal-install need 'ar'?

Yes indeed, see the original issue (https://github.com/NixOS/nixpkgs/issues/55995).
