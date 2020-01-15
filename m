From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_9: fix compilation of HIP-code
Date: Wed, 15 Jan 2020 21:37:27 +0000
Message-ID: <77476.c574867801@nixpkgs.nixlore.dev>
In-Reply-To: <77476@nixpkgs.nixlore.dev>
References: <77476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77476#issuecomment-574867801
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed the problem with clang 8 and 9, for clang7 I would need some more work to get older versions of the device libraries.
I will close this PR while I try to get this fixed upstream, since these changes will not be needed once this is fixed.
