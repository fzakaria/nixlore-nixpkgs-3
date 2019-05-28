From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 28 May 2019 02:51:00 +0000
Message-ID: <62137.rc287914006@nixpkgs.nixlore.dev>
In-Reply-To: <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r287914006
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = with pkgs; [
> +    gtk3
> +    vlc
> +    gobject-introspection
> +    (poppler.override {introspectionSupport = true; })
> +  ];
> +
> +  propagatedBuildInputs =  with python3Packages; [

Extra space not required.
