From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] coturn: apply patch for CVE-2020-6061/6062
Date: Wed, 29 Apr 2020 10:48:14 +0000
Message-ID: <86271.c621123903@nixpkgs.nixlore.dev>
In-Reply-To: <86271@nixpkgs.nixlore.dev>
References: <86271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86271#issuecomment-621123903
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-url ≠ fetchpatch. fetchpatch applies additional normalization, so hashes do not match.
