From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 20:45:08 +0000
Message-ID: <50957.c445965954@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-445965954
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is makeBinPath preferred to something like "${solc}/bin"?
> 
> `makeBinPath` basically does that.
> 
> It's well commented here
> 
> [nixpkgs/lib/strings.nix](https://github.com/NixOS/nixpkgs/blob/475d653afdbd8fe3e00ccfd22a30014b0df7aeaa/lib/strings.nix#L163)
> 
> Line 163 in [475d653](/NixOS/nixpkgs/commit/475d653afdbd8fe3e00ccfd22a30014b0df7aeaa)
>  makeBinPath = makeSearchPathOutput "bin" "bin";

Yeah, but because the implementation is so simple, I'm not sure what the benefit is of hiding it behind a function :)

Anyway, this is probably OT.
