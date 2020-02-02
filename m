From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MozPhab: init at 0.1.74
Date: Sun, 02 Feb 2020 11:21:54 +0000
Message-ID: <79012.rc373837847@nixpkgs.nixlore.dev>
In-Reply-To: <79012.patch.2b1a779e3dd7@nixpkgs.nixlore.dev>
References: <79012@nixpkgs.nixlore.dev> <79012.patch.2b1a779e3dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79012#discussion_r373837847
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/MozPhab/default.nix b/pkgs/applications/misc/MozPhab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Phabricator CLI from Mozilla to support submission of a series of commits";
> +    longDescription = ''
> +      MozPhab is a custom command-line tool, moz-phab, which communicates to
> +      Phabricator’s API, providing several conveniences, including support for
> +      submitting series of commits.
> +    '';
> +    homepage = https://moz-conduit.readthedocs.io/en/latest/phabricator-user.html;

Quote URL please.
