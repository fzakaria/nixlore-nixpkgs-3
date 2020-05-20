From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 20 May 2020 12:58:48 +0000
Message-ID: <87711.c631457491@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-631457491
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gares
> This is draft PR ready to be promoted to a real PR? It seems so

Not until we release hiearchy builder (I faked the existence of `0.9.1+alpha1` here)
EDIT: And not until #88087 is merged.


@Zimmi48 
> @CohenCyril I recommend fetching the dune-release tarball, i.e. something like

~I will try~ it works indeed (EDIT: I just had to fix the homepage which used to be provided by `fetchFromGithub`)

> It's also a bit depressing that this PR has to move away from using `buildDunePackage`, with all the complexity that calling `mkDerivation` directly entails.

I agree,... @gares what difference would it make if we called dune directly rather than make?

In commit  25b66e1 I tried and I saw no problem. Would a problem occur on different uses that coq-elpi and hierarchy-builder?
