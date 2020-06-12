From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Fri, 12 Jun 2020 08:18:40 +0000
Message-ID: <85776.rc439276688@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r439276688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "jpcima";
> +    repo = pname;
> +    rev = "462020e33e24c0204a375dc95e2c28654cc917b8";
> +    sha256 = "12nl7qn7mnykk7v8q0j2n8kfq0xc46n0i45z6qcywspadwnncmd4";
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''

We prefer having all the phases in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
