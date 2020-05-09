From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tockloader: init at v1.4.0
Date: Sat, 09 May 2020 01:08:58 +0000
Message-ID: <80829.rc422435562@nixpkgs.nixlore.dev>
In-Reply-To: <80829.patch.70b9b715c524@nixpkgs.nixlore.dev>
References: <80829@nixpkgs.nixlore.dev> <80829.patch.70b9b715c524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80829#discussion_r422435562
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tockloader/default.nix b/pkgs/development/tools/misc/tockloader/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pytoml
> +    pyserial
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tock/tockloader";
> +    license = licenses.mit;
> +    description = "Tool for programming Tock onto hardware boards.";

please add yourself as a maintainer :)
