From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mencal: init at 3.0
Date: Wed, 17 Jan 2018 00:28:36 +0000
Message-ID: <33958.rc161927391@nixpkgs.nixlore.dev>
In-Reply-To: <33958.patch.7e8862632235@nixpkgs.nixlore.dev>
References: <33958@nixpkgs.nixlore.dev> <33958.patch.7e8862632235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33958#discussion_r161927391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mencal/default.nix b/pkgs/applications/misc/mencal/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Menstruation calendar";
> +    longDescription = ''
> +      Mencal is a simple variation of the well-known unix command cal.
> +      The main difference is that you can have some periodically repeating
> +      days highlighted in color. This can be used to track
> +      menstruation (or other) cycles conveniently.
> +    '';
> +    homepage = "http://www.kyberdigi.cz/projects/mencal/english.html";

Why not use `with stdenv.lib;`?
