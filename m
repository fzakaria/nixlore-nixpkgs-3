From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Tue, 14 Feb 2017 00:39:50 +0000
Message-ID: <22770.rc100935766@nixpkgs.nixlore.dev>
In-Reply-To: <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r100935766
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.cs.ox.ac.uk/projects/fdr/;
> +    description = "The CSP refinement checker";
> +    license = stdenv.lib.licenses.unfreeRedistributable;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.nickhu ];
> +  };

This is minor, but plesae use ```maintainers = with maintainers; [ nickhu ];```.
