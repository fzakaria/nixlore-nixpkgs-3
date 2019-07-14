From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sun, 14 Jul 2019 14:26:20 +0000
Message-ID: <56893.rc303246518@nixpkgs.nixlore.dev>
In-Reply-To: <56893.rc303222529@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.rc303222529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303246518
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ili2c/default.nix b/pkgs/tools/misc/ili2c/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The INTERLIS Compiler";
> +    longDescription = ''
> +      Checks the syntactical correctness of an INTERLIS data model.
> +    '';
> +    homepage = https://www.interlis.ch/downloads/ili2c;

This is a brand new thing. There is an RFC to deprecate unquoted urls. So if (more realistically when) that RFC is accepted the answer will be to always quote.
