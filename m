From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-fever-api: Init at 2.2.0
Date: Mon, 29 Jul 2019 12:25:58 +0000
Message-ID: <65532.rc308200483@nixpkgs.nixlore.dev>
In-Reply-To: <65532.rc308022147@nixpkgs.nixlore.dev>
References: <65532@nixpkgs.nixlore.dev> <65532.rc308022147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65532#discussion_r308200483
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-fever-api/default.nix b/pkgs/servers/tt-rss/plugin-fever-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DigitalDJ";
> +    repo = "tinytinyrss-fever-plugin";
> +    rev = version;
> +    sha256 = "000ys6r6a90x1v6fjyb86b0aab6j7g2d29w8d5sccyv895m4x8r1";
> +  };
> +
> +  patches = [

Yeah, this patch can be dropped. I probably added it during debugging, sorry.
