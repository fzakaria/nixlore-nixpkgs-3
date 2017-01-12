From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Thu, 12 Jan 2017 11:13:31 +0000
Message-ID: <21734.c272137573@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-272137573
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rename it to something less canonical-sounding than "nix-prefetch-source" (if you have ideas?)

`nix-prefetch-and-update`?

> move the importSource helper into a passthru attribute of the package instead of directly in lib

How about moving it to `tools/package-management/nix-prefetch-and-update`, alongside `nix-prefetch-scripts`?

I’d merge, since I think it’s a valuable addition. Once nicer ways come around we can merge the packages to them.
