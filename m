From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] secretstorage init at version 2.3.1
Date: Mon, 04 Sep 2017 09:12:39 +0000
Message-ID: <28916.rc136776887@nixpkgs.nixlore.dev>
In-Reply-To: <28916.patch.ab2881a4754e@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev> <28916.patch.ab2881a4754e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916#discussion_r136776887
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mitya57";
> +    repo = "secretstorage";
> +    rev = version;
> +    sha256 = "1sjd2jjbxgkkxyrfwx89x0hsnn39w2cr2qkxbg1iz52znr4sqism";
> +  };
> +
> +  postPatch = "patchShebangs .";

why is this needed?
