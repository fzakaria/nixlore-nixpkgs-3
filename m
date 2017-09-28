From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkdocs: Initialise at 0.16.3
Date: Thu, 28 Sep 2017 11:24:35 +0000
Message-ID: <29808.rc141591495@nixpkgs.nixlore.dev>
In-Reply-To: <29808.rc141103203@nixpkgs.nixlore.dev>
References: <29808@nixpkgs.nixlore.dev> <29808.rc141103203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29808#discussion_r141591495
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    markdown
> +    jinja2
> +  ];
> +
> +  meta = {
> +    homepage = http://mkdocs.org/;
> +    description = "Project documentation with Markdown";
> +    license = lib.licenses.bsd2;

Not really. I just needed to use it to build some documentation, so I felt like writing a trivial expression for the benefit of future users. I’m not even sure I’ll continue using mkdocs myself.
