From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 02:21:04 +0000
Message-ID: <64319.rc524842045@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc524425904@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc524425904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524842045
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      branchName = "cling-patches";
> +
> +      sha256 = "181xfci1r9bs8r9grj9wbgi95sy85dj2nc6ggw9yjlhx94d0412y";
> +      leaveDotGit = true;
> +      deepClone = true;
> +    };
> +
> +    configurePhase = ''

Done
