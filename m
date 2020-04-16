From: "hdclark" <hdclark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ygor: init at 20200415.1
Date: Thu, 16 Apr 2020 17:06:54 +0000
Message-ID: <85339.rc409714535@nixpkgs.nixlore.dev>
In-Reply-To: <85339.rc409311888@nixpkgs.nixlore.dev>
References: <85339@nixpkgs.nixlore.dev> <85339.rc409311888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85339#discussion_r409714535
X-GitHub-Login: hdclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ygor/default.nix b/pkgs/development/libraries/ygor/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "hdclark";
> +    repo = "ygor";
> +
> +    # Reminder: the sha256 hash can be computed via:
> +    #  nix-prefetch-url --unpack "https://github.com/hdclark/ygor/archive/${rev}.tar.gz"
> +    #

Thanks for letting me know. I found it useful to document since a standard `wget '...' -O - | sha256sum -` won't work. However, I'm fine with removing it if necessary.
