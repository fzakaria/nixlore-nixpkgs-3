From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-github?
Date: Wed, 16 Aug 2017 13:19:11 +0000
Message-ID: <21732.c322768171@nixpkgs.nixlore.dev>
In-Reply-To: <21732@nixpkgs.nixlore.dev>
References: <21732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21732#issuecomment-322768171
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least two bits:

- `nix-prefetch-url -A` is not documented in `--help`
- prefetching nixpkgs is not easy with this method. As @lukego states we'd have to print the arguments to the `fetch*` function to really be iterative
