From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmousepasteblock: init at 1.0
Date: Sat, 11 Jan 2020 08:09:59 +0000
Message-ID: <76374.rc365507774@nixpkgs.nixlore.dev>
In-Reply-To: <76374.patch.b5f4974a7bd9@nixpkgs.nixlore.dev>
References: <76374@nixpkgs.nixlore.dev> <76374.patch.b5f4974a7bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76374#discussion_r365507774
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xmousepasteblock/default.nix b/pkgs/tools/X11/xmousepasteblock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Middle mouse button primary X selection/clipboard paste disabler";
> +    homepage = https://github.com/milaq/XMousePasteBlock;
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = [ maintainers.petercommand ];
> +  };
> +}
> +

These newlines are useless.
