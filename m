From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 08 Oct 2019 09:27:43 +0000
Message-ID: <62137.rc332416381@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc331656712@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc331656712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r332416381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  propagatedBuildInputs =  with python3Packages; [
> +    pycairo
> +    pygobject3
> +    python-vlc
> +  ];
> +
> +  postInstall = ''

If this is still needed then something is still broken.
