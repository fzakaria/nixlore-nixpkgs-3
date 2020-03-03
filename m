From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetpixie: 1.2.2 -> 1.3.1
Date: Tue, 03 Mar 2020 09:33:36 +0000
Message-ID: <81554.c593854189@nixpkgs.nixlore.dev>
In-Reply-To: <81554@nixpkgs.nixlore.dev>
References: <81554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81554#issuecomment-593854189
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also ran nixfmt for consistent formatting of future changes.
> 
> This is more for general nix code, the style the package had before was formatting specific for expressions in nixpkgs https://github.com/nix-community/nixpkgs-fmt. I'd prefer if you reverted it.

Sorry about that, did not know there are two styles in play. I've completely reverted formatting changes and ran `nixpkgs-fmt` over the file to ensure it conforms to nixpkgs standards.
