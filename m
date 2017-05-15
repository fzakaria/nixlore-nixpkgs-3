From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 06:33:42 +0000
Message-ID: <25791.rc116418255@nixpkgs.nixlore.dev>
In-Reply-To: <25791.r38037045@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev> <25791.r38037045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#discussion_r116418255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy.nix b/pkgs/development/python-modules/ftfy.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "0pqnzgipfjb92fcyqklkg8zqfm1w596rngw31q5hq0qdap3w70hd";        
> +  };
> +
> +  propagatedBuildInputs = [ html5lib wcwidth];
> +
> +  buildInputs = [
> +    pytest
> +    nose

It needs pytest and nose, but uses unittest as runner? That's odd.
