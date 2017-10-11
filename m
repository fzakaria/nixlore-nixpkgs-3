From: "dupgit" <dupgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adds cdpfgl programs into nix.
Date: Wed, 11 Oct 2017 16:42:40 +0000
Message-ID: <30291.rc144068102@nixpkgs.nixlore.dev>
In-Reply-To: <30291.rc144029020@nixpkgs.nixlore.dev>
References: <30291@nixpkgs.nixlore.dev> <30291.rc144029020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30291#discussion_r144068102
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

Hi, 

I'm not sure of what it means but as I'm already the core developer of the project I would say why not. Do I have to fill something somewhere ?

Thanks.
