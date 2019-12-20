From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Fri, 20 Dec 2019 19:52:36 +0000
Message-ID: <75449.c568066876@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-568066876
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have attempted to fix the `ghcide` build in Nixpkgs, too, but it is quite a mess. Honestly, I think it's much easier to work with upstream to fix `ghcide`'s build with recent versions of its dependencies than trying to build it in Nixpkgs with old ones.
