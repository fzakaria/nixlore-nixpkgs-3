From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:36:16 +0000
Message-ID: <606534.rc5035533929@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035533929
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223163616.uXdcpb1uIXDiTB8hoIZr5W7v85SS8sFHDCF9KgJKtQA@z>

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -237,35 +250,42 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +      "amplipi"
>        "apple_music"
>        "audible"
>        "audiobookshelf"
>        "bluesound"
>        "chromecast"
>        "dlna"
> -      "fastmcp_server"

Now in the community catalog, music-assistant [recommends](https://www.music-assistant.io/plugins/fastmcp-server/) you use their inbuilt mcp server.
