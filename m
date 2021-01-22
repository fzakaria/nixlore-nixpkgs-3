From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Fri, 22 Jan 2021 03:48:22 +0000
Message-ID: <85636.c765101789@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765101789
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that the right approach?

LGTM

you can do `nix-store --query --tree $(nix-build)` to verify which version was included into the closure
