From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Thu, 20 Feb 2020 17:39:19 +0000
Message-ID: <73723.rc382153778@nixpkgs.nixlore.dev>
In-Reply-To: <73723.rc382138505@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.rc382138505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382153778
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lyra/default.nix b/pkgs/development/libraries/lyra/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bfgroup";
> +    repo = "lyra";
> +    rev = version;
> +    sha256 = "1wcwsmg41bmjir6pjrjxrwccqj25d9068ifi9m6xz6q3fhaq6s81";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles meson ninja ];

Oops, fixed!
