From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packr: init at 2.1.0
Date: Sat, 06 Apr 2019 15:56:01 +0000
Message-ID: <59054.rc272800013@nixpkgs.nixlore.dev>
In-Reply-To: <59054.patch.39e703941ad3@nixpkgs.nixlore.dev>
References: <59054@nixpkgs.nixlore.dev> <59054.patch.39e703941ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59054#discussion_r272800013
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -10,6 +10,8 @@
>  # modSha256 is the sha256 of the vendored dependencies
>  , modSha256
>  
> +, modAttrs ? {}

Please add a description of what modAttrs is to help other people reading the expression.
