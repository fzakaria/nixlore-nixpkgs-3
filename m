From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Literate: init at 2017-05-28
Date: Mon, 28 Aug 2017 13:15:58 +0000
Message-ID: <28224.rc135521087@nixpkgs.nixlore.dev>
In-Reply-To: <28224.rc135403699@nixpkgs.nixlore.dev>
References: <28224@nixpkgs.nixlore.dev> <28224.rc135403699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28224#discussion_r135521087
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  installPhase = "install -D bin/lit $out/bin/lit";
> +
> +  meta = with stdenv.lib; {
> +    description = "A literate programming tool for any language";
> +    homepage    = http://literate.zbyedidia.webfactional.com/;
> +    license = licenses.mit;
> +    platforms = platforms.unix;

Thank you. I appreciate the corrections. I notice the CI is still failing. I'm not sure of the best way to proceed regarding that. The specific failure I'm not familiar with. Do you have any suggestions?
