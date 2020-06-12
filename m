From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Fri, 12 Jun 2020 13:03:31 +0000
Message-ID: <82442.rc439405095@nixpkgs.nixlore.dev>
In-Reply-To: <82442.rc439396462@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.rc439396462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r439405095
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/redkite/default.nix b/pkgs/development/libraries/redkite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ cairo ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://gitlab.com/iurie-sw/redkite";
> +    description = "A small GUI toolkit";
> +    license = stdenv.lib.licenses.gpl3;

Good catch!
Do you always read the source of packages you review?

https://github.com/iurie-sw/redkite/issues/25
