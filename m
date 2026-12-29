From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Tue, 29 Dec 2026 00:20:26 +0000
Message-ID: <605155.c8168980811@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155#issuecomment-8168980811
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the saxonche removes the unfree aspect + seemed necessary only in tests so I am not sure it's a breaking change. Seems to be used for XML ingestion.
Seems like it should have come from doclang anyway ?
 https://github.com/docling-project/docling-core/blob/c652f3597282e03a82684064e890e57030d4b36a/pyproject.toml#L135

Self merging since docling has no maintainer, it fixes docling-serve and this PR might unblock r-ryan bot when bumping doclang to 0.12
