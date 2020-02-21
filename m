From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfda: init at 0.2.1
Date: Fri, 21 Feb 2020 15:47:10 +0000
Message-ID: <72875.rc382655243@nixpkgs.nixlore.dev>
In-Reply-To: <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
References: <72875@nixpkgs.nixlore.dev> <72875.patch.16ddedf201b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72875#discussion_r382655243
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/pyfda/default.nix b/pkgs/applications/science/misc/pyfda/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    wrapQtApp "$out"/bin/pyfdax
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python filter design analysis tool";
> +    homepage = "https://github.com/chipmuenk/pyfda";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.sb0 ];

Could you please put a `platforms` attribute?
