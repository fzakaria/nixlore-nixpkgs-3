From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-tool: init at 0.9.0
Date: Sat, 22 Jun 2019 20:22:26 +0000
Message-ID: <63655.rc296456384@nixpkgs.nixlore.dev>
In-Reply-To: <63655.rc296455117@nixpkgs.nixlore.dev>
References: <63655@nixpkgs.nixlore.dev> <63655.rc296455117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63655#discussion_r296456384
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-tool/default.nix b/pkgs/tools/security/sequoia-tool/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  LIBCLANG_PATH = libclang + "/lib";
> +
> +  cargoBuildFlags = [ "--package=sequoia-tool" ];
> +
> +  cargoSha256 = "03fn0vmaa8axc4yf761ds46p1hxkimbr4dzlbp018rmhgilb96p7";
> +
> +  meta = with stdenv.lib; {
> +    description = "";

Yes! Must have slipped my mind, sorry about that ^^'
