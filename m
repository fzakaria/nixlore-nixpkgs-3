From: "takikawa" <takikawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: init at 1.6.15
Date: Fri, 31 Mar 2017 00:06:56 +0000
Message-ID: <24490.rc109065552@nixpkgs.nixlore.dev>
In-Reply-To: <24490.rc109063558@nixpkgs.nixlore.dev>
References: <24490@nixpkgs.nixlore.dev> <24490.rc109063558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24490#discussion_r109065552
X-GitHub-Login: takikawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfdump/default.nix b/pkgs/tools/networking/nfdump/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Tools for working with netflow data";
> +    longDescription = ''
> +      nfdump is a set of tools for working with netflow data.
> +    '';
> +    homepage = https://github.com/phaag/nfdump;
> +    license = with licenses; bsd3;
> +    maintainers = with maintainers; [ takikawa ];

Thanks, I think I've addressed that now (and for `platforms`).
