From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsawk: init at 1.5-pre
Date: Thu, 26 Oct 2017 22:54:52 +0000
Message-ID: <30810.rc147288580@nixpkgs.nixlore.dev>
In-Reply-To: <30810.rc147019902@nixpkgs.nixlore.dev>
References: <30810@nixpkgs.nixlore.dev> <30810.rc147019902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30810#discussion_r147288580
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/jsawk/default.nix b/pkgs/tools/text/jsawk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    wrapProgram $out/bin/jsawk \
> +      --prefix PATH : "${spidermonkey}/bin"
> +  '';
> +
> +  meta = {
> +    description = "Jsawk is like awk, but for JSON";
> +    homepage = https://github.com/micha/jsawk;
> +    license = "unknown";

@vyp I think it's safe to call it public domain based on the "no rights reserved"

Licenses :crying_cat_face:
