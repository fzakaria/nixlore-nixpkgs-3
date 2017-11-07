From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 13:07:14 +0000
Message-ID: <31346.rc149361306@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149329914@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149329914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149361306
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, doxygen ? null, graphviz ? null, imagemagick ? null
> +
> +# for manual, tetex is used to get the eps2pdf binary
> +# texlive to get latexmk. building manual still fails though
> +, dia, tetex ? null, ghostscript ? null, texlive ? null
> +
> +, withDoc ? false
> +, withManual ? false

you can opt-out from installing documentation.
