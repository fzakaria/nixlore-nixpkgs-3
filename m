From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molly-guard: init at 0.6.3
Date: Fri, 28 Oct 2016 13:16:11 +0000
Message-ID: <19942.rc85527582@nixpkgs.nixlore.dev>
In-Reply-To: <19942.patch.4a7cf195a4d1@nixpkgs.nixlore.dev>
References: <19942@nixpkgs.nixlore.dev> <19942.patch.4a7cf195a4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19942#discussion_r85527582
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/molly-guard/default.nix b/pkgs/os-specific/linux/molly-guard/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Attempts to prevent you from accidentally shutting down or rebooting machines";
> +    homepage    = https://anonscm.debian.org/git/collab-maint/molly-guard.git/;
> +    license     = licenses.artistic2;
> +    platforms   = platforms.linux;
> +    maintainers = [ ];
> +    priority    = -10;

I don't think `priority` is needed.
