From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.asn1-types: backport 0.3.3 -> 0.3.4
Date: Wed, 22 Apr 2020 09:31:01 +0000
Message-ID: <85754.c617665660@nixpkgs.nixlore.dev>
In-Reply-To: <85754@nixpkgs.nixlore.dev>
References: <85754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85754#issuecomment-617665660
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch Hmm, I couldn't find anything upstream that talked about what the 0.3.4 release fixes.  Upstream unfortunately doesn't provide a changelog.

However, there is https://github.com/vincenthz/hs-asn1/issues/35.  If this is the issue that is fixed, could you include a link to this as well?

Other than that, I think this fix looks good.

--------------------------------------------

Although, it does cause quite a lot of rebuilds.

What are the rules about when something needs to be merged into `staging-20.03`? @jonringer @worldofpeace 

Is `staging-20.03` even a thing?  I actually don't know that much about how the `release-*` branches work.
