From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agenda: init at 1.0.12
Date: Fri, 31 Jan 2020 09:14:55 +0000
Message-ID: <78723.rc373379989@nixpkgs.nixlore.dev>
In-Reply-To: <78723.rc372670486@nixpkgs.nixlore.dev>
References: <78723@nixpkgs.nixlore.dev> <78723.rc372670486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78723#discussion_r373379989
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/agenda/default.nix b/pkgs/applications/office/agenda/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru = {
> +    updateScript = pantheon.updateScript {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple, fast, no-nonsense to-do (task) list for elementary OS";

You're totally right :+1:
