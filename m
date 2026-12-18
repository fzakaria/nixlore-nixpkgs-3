From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rubberband: split `dev` output
Date: Fri, 18 Dec 2026 06:00:35 +0000
Message-ID: <583792.c7831827322@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792#issuecomment-7831827322
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218060035.yIrUZrwZoY1ctWuypuRWoxoIdgnegTKBEhzRP3Nmq0I@z>

+1 to this, I noticed this closure size issue on my system as well. Can you rebase and ensure the eval passes? I think the merge queue eval failures were simply because strictDeps/__structuredAttrs were separately enabled in https://github.com/NixOS/nixpkgs/pull/593605, so we can just drop those changes here.
