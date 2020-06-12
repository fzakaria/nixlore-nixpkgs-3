From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwc: init at 0.22-4
Date: Fri, 12 Jun 2020 11:00:12 +0000
Message-ID: <88975.rc439352304@nixpkgs.nixlore.dev>
In-Reply-To: <88975.rc439345141@nixpkgs.nixlore.dev>
References: <88975@nixpkgs.nixlore.dev> <88975.rc439345141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88975#discussion_r439352304
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gwc/default.nix b/pkgs/applications/audio/gwc/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AlisterH";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0xvfra32dchnnyf9kj5s5xmqhln8jdrc9f0040hjr2dsb58y206p";
> +  };
> +
> +  buildInputs = [

Thanks, all done.
