From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recurseIntoAttrs of coqPackages
Date: Wed, 29 May 2019 13:44:38 +0000
Message-ID: <62217.c496942707@nixpkgs.nixlore.dev>
In-Reply-To: <62217@nixpkgs.nixlore.dev>
References: <62217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62217#issuecomment-496942707
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `coqPackages` already has `recurseIntoAttrs`. What prevents hydra from building them is the call to `dontDistribute`.

What if I want each `coqPacakges_*` for each version of Coq to be built by hydra?
