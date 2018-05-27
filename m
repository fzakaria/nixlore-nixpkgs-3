From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sun, 27 May 2018 14:44:48 +0000
Message-ID: <41029.c392336380@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392336380
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue to consider is that some Haskell packages are already prefixed with `haskell-`. For example, https://hackage.haskell.org/package/haskell-abci . It seems nice that Repology uses `:` for separating the package namespaces because a `:` is less likely to appear in the name of a package.
