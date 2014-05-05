From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLocalCabal: allow drvArgs in buildLocalCabalWithArgs
Date: Mon, 05 May 2014 20:56:47 +0000
Message-ID: <2529.c42238438@nixpkgs.nixlore.dev>
In-Reply-To: <2529@nixpkgs.nixlore.dev>
References: <2529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2529#issuecomment-42238438
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabalDrvArgs` ?

> On 5 òðàâ. 2014, at 23:48, Shea Levy notifications@github.com wrote:
> 
> Hmm so drvArgs is maybe not the best name, since that's the name for arguments passed to the primitive derivation function. Can you name this something that indicates that it's arguments that will be passed to cabal.mkDerivation?
> 
> —
> Reply to this email directly or view it on GitHub.
