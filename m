From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level nixpkgs-headless package set
Date: Fri, 11 Jun 2021 16:07:52 +0000
Message-ID: <29135.c859685945@nixpkgs.nixlore.dev>
In-Reply-To: <29135@nixpkgs.nixlore.dev>
References: <29135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-859685945
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this could work like `pkgsStatic`.
The lack of binaries for at least `qemu` caused a bunch of pain for @tfc's team and me as the maintainer of arion. Other than that the module kind of works, even if surprising. https://github.com/hercules-ci/arion/issues/124
