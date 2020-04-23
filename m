From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyclipper: init at 1.1.0.post3
Date: Thu, 23 Apr 2020 16:46:40 +0000
Message-ID: <85871.rc413957462@nixpkgs.nixlore.dev>
In-Reply-To: <85871.patch.0e285b6d8d9e@nixpkgs.nixlore.dev>
References: <85871@nixpkgs.nixlore.dev> <85871.patch.0e285b6d8d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85871#discussion_r413957462
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyclipper/default.nix b/pkgs/development/python-modules/pyclipper/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "zip";
> +    sha256 = "164yksvqwqvwzh8f8lq92asg87hd8rvcy2xb5vm4y4ccvd5xgb7i";
> +  };
> +
> +  buildInputs = [

nativeBuildInputs
