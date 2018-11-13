From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-globalprotect: init at 7.08
Date: Tue, 13 Nov 2018 10:55:28 +0000
Message-ID: <49927.rc232988354@nixpkgs.nixlore.dev>
In-Reply-To: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev> <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927#discussion_r232988354
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect-globalprotect/default.nix b/pkgs/tools/networking/openconnect-globalprotect/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchGit {
> +    url = "https://github.com/dlenski/openconnect.git";
> +    rev = "2d2da4771acb5acad31102c343372cb1390bbec3";
> +    ref = "globalprotect";
> +  };
> +
> +  outputs = [ "out" "dev" ];

Does this really create a meaningful dev output? What does it include?
