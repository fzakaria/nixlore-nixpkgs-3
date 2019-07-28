From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-fever-api: Init at 2.2.0
Date: Sun, 28 Jul 2019 22:57:00 +0000
Message-ID: <65532.rc308022147@nixpkgs.nixlore.dev>
In-Reply-To: <65532.patch.ec34d6d13e26@nixpkgs.nixlore.dev>
References: <65532@nixpkgs.nixlore.dev> <65532.patch.ec34d6d13e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65532#discussion_r308022147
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

I kind of doubt this is actually needed. I'll deploy a version without it and test if it works.
