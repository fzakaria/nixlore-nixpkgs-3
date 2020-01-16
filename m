From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxv: init at 0.6.0
Date: Thu, 16 Jan 2020 19:50:04 +0000
Message-ID: <77641.rc367616906@nixpkgs.nixlore.dev>
In-Reply-To: <77641.rc367257423@nixpkgs.nixlore.dev>
References: <77641@nixpkgs.nixlore.dev> <77641.rc367257423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77641#discussion_r367616906
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rxv/default.nix b/pkgs/development/python-modules/rxv/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "wuub";
> +    repo = pname;
> +    # Releases are not tagged
> +    rev = "9b586203665031f93960543a272bb1a8f541ed37";
> +    sha256 = "1dw3ayrzknai2279bhkgzcapzw06rhijlny33rymlbp7irp0gvnj";
> +  };

Done
