From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: use meta.{pkg,cmake}ConfigModules and add test
Date: Wed, 23 Dec 2026 15:26:45 +0000
Message-ID: <606507.c7998218017@nixpkgs.nixlore.dev>
In-Reply-To: <606507@nixpkgs.nixlore.dev>
References: <606507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606507#issuecomment-7998218017
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223152645.pF_VimWWRSYIRQncjUKSHJq8c3RVTEbA39_7QRAt2So@z>

I'm not sure why this triggers rebuilds at all? Broken packages are already broken on Hydra.

Edit: Ah, I see, the Haskell builder actually looks at `meta.pkgConfigModules`.
