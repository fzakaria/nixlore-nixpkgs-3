From: "xnaveira" <xnaveira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: init at 1.9.4
Date: Fri, 02 Mar 2018 17:42:49 +0000
Message-ID: <36212.rc171914004@nixpkgs.nixlore.dev>
In-Reply-To: <36212.rc171858558@nixpkgs.nixlore.dev>
References: <36212@nixpkgs.nixlore.dev> <36212.rc171858558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36212#discussion_r171914004
X-GitHub-Login: xnaveira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/1.9.nix b/pkgs/tools/admin/ansible/1.9.nix
> @@ -0,0 +1,51 @@
> [...]
> +      owner = "pallets";
> +      repo = "jinja";
> +      rev = version;
> +      sha256 = "0m6g6fx6flxb6hrkw757mbx1gxyrmj50w27m2afdsvmvz0zpdi2a";
> +    };
> +  });
> +in buildPythonPackage rec {
> +  version = "1.9.4";

Ok
