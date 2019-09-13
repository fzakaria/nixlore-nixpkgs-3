From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Fri, 13 Sep 2019 19:17:14 +0000
Message-ID: <66496.c531359235@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531359235
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also given this an extra thought. I think I agree on the argument that; if supporting older versions involves nothing else than overriding version and hash, I don't see why users cannot overlay as needed?

I have no principled arguments against having multiple versions in nixpkgs, as long as we can guarantee that they're all stable and someone actively maintain them. Unfortunately, I don't have the time myself to guarantee the working order of all versions from 1.9 -> 1.15, nor can I say whether the NixOS module will be properly backward compatible. If possible, I'd prefer the NixOS module to be compatible with all nixpkgs-available package versions, and thus I think the module discussion is relevant.
