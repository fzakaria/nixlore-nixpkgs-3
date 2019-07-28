From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zfs replication
Date: Sun, 28 Jul 2019 07:48:37 +0000
Message-ID: <65407.rc307989915@nixpkgs.nixlore.dev>
In-Reply-To: <65407.patch.2e7355ff13a5@nixpkgs.nixlore.dev>
References: <65407@nixpkgs.nixlore.dev> <65407.patch.2e7355ff13a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65407#discussion_r307989915
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringcase/default.nix b/pkgs/development/python-modules/stringcase/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "023hv3gknblhf9lx5kmkcchzmbhkdhmsnknkv7lfy20rcs06k828";
> +  };
> +
> +  checkInputs = [];

remove unused attributes
