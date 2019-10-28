From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Mon, 28 Oct 2019 12:19:48 +0000
Message-ID: <54530.rc339532765@nixpkgs.nixlore.dev>
In-Reply-To: <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r339532765
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1345,6 +1345,15 @@ in
>  
>    duperemove = callPackage ../tools/filesystems/duperemove { };
>  
> +  dvc = callPackage ../applications/version-management/dvc { };
> +
> +  dvc-with-remotes = callPackage ../applications/version-management/dvc {

Is this variant needed? Users can override themselves, not.
