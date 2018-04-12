From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme.sh: init at 2.7.8
Date: Thu, 12 Apr 2018 19:59:12 +0000
Message-ID: <38856.rc181203879@nixpkgs.nixlore.dev>
In-Reply-To: <38856.patch.7c96778cfac7@nixpkgs.nixlore.dev>
References: <38856@nixpkgs.nixlore.dev> <38856.patch.7c96778cfac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38856#discussion_r181203879
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Neilpang";
> +    repo = "acme.sh";
> +    rev = version;
> +    sha256 = "0zm64z7av63xi7yjhljab2i8q1vx4q1mpcmcm58jm6k4babalxrf";
> +  };
> +
> +  phases = [ "installPhase" ];

See https://github.com/NixOS/nixpkgs/issues/28910.
