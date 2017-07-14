From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 14 Jul 2017 00:08:33 +0000
Message-ID: <27319.c315234619@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315234619
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Looking good! Some of the complexity of the `*scope` stuff I think @nbp and @peti want to remove altogether, but that can be done later of course.

I think `iself` and `WithSelf` should become `output` and `WithOutput`---I don't want to confuse people over `iself` vs `self`. Despite what I said earlier in person, I think `output` might be a clear name than `interface`--so the function would be like `mkOutput` or something.
