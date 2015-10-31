From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.10.3 (and later) don't compile on NixOS
Date: Sat, 31 Oct 2015 23:12:49 +0000
Message-ID: <10752.c152780089@nixpkgs.nixlore.dev>
In-Reply-To: <10752@nixpkgs.nixlore.dev>
References: <10752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10752#issuecomment-152780089
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet, since I don't know whether this is a GHC bug. It would be useful to a bisect to a specific commit. What's the best way to do that (`nix-shell` throws away build artifacts at each invocation)?
