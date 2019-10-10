From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argbash: init at 2.8.1
Date: Thu, 10 Oct 2019 18:55:21 +0000
Message-ID: <70489.rc333683267@nixpkgs.nixlore.dev>
In-Reply-To: <70489.patch.f8a71878806b@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev> <70489.patch.f8a71878806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489#discussion_r333683267
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ autoconf ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bash argument parsing code generator";
> +    homepage = "https://argbash.io/";

No quote around the url.
