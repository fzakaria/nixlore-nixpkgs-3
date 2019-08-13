From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Tue, 13 Aug 2019 15:38:04 +0000
Message-ID: <66444.c520888276@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-520888276
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, 

> @worldofpeace the patch comes straight from [AdoptOpenJDK/IcedTea-Web#346](https://github.com/AdoptOpenJDK/IcedTea-Web/pull/346) (i.e. https://patch-diff.githubusercontent.com/raw/AdoptOpenJDK/IcedTea-Web/pull/346.patch)
> 
> The binary blobs are
> 
>     * `tests/netx/unit/net/sourceforge/jnlp/runtime/j1.jar`
> 
>     * `tests/netx/unit/net/sourceforge/jnlp/runtime/jar03_dotdotN1.jar`
> 
> 
> They are used in tests, the Changelog in the diff has some more information. I don't think that the nix package has ever run all tests, so I think it should be OK to not have them in the scope of this PR.
> 
> Looking forward to hearing from you.
> 
> Thanks

Ok, that clears up "Also, is it possible these binary blobs were important?" but I still think we shouldn't have such a large patch in nixpkgs for practical reasons.

Do you disagree @grahamc?
