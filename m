From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 14:49:35 +0000
Message-ID: <25804.rc116511266@nixpkgs.nixlore.dev>
In-Reply-To: <25804.r38138174@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev> <25804.r38138174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#discussion_r116511266
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gensim.nix b/pkgs/development/python-modules/gensim.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1wn7bji9b80wn1yggmh7a0dlwzdjr6cp24x4p33j2rf29lxnm2kc";
> +  };
> +
> +  propagatedBuildInputs = [

indentation
