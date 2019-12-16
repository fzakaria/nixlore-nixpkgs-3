From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: init at 0.13.3
Date: Mon, 16 Dec 2019 02:26:19 +0000
Message-ID: <75548.rc358031741@nixpkgs.nixlore.dev>
In-Reply-To: <75548.rc357268337@nixpkgs.nixlore.dev>
References: <75548@nixpkgs.nixlore.dev> <75548.rc357268337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75548#discussion_r358031741
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2025,6 +2025,8 @@ in
>  
>    step-cli = callPackage ../tools/security/step-cli { };
>  
> +  step-ca = callPackage ../tools/security/step-ca { };

Done.
