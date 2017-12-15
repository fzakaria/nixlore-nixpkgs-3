From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Fri, 15 Dec 2017 19:56:28 +0000
Message-ID: <32516.c352097393@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352097393
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine oh, yeah, I don't use `node2nix` for packaging npm projects anymore because its generated Nix code can't be overridden (unlike that from `nixfromnpm`) and there are a few other nodejs isolation issues I ran into (that I cannot remember). Also the version of node `node2nix` is selecting for you there is old, I don't think Daedalus will build with Node 4.x.
