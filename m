From: "dupgit" <dupgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adds cdpfgl programs into nix.
Date: Wed, 11 Oct 2017 18:48:33 +0000
Message-ID: <30291.rc144102544@nixpkgs.nixlore.dev>
In-Reply-To: <30291.rc144029020@nixpkgs.nixlore.dev>
References: <30291@nixpkgs.nixlore.dev> <30291.rc144029020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30291#discussion_r144102544
X-GitHub-Login: dupgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/cdpfgl/default.nix b/pkgs/applications/backup/cdpfgl/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/dupgit/sauvegarde;
> +    description = "Continuous data protection for GNU/Linux (cdpfgl).";
> +    maintainers = "Olivier Delhomme";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

Ok. Thanks.
