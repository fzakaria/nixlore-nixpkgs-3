From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_5: init at 2.5.0
Date: Fri, 30 Mar 2018 10:39:47 +0000
Message-ID: <38109.rc178271213@nixpkgs.nixlore.dev>
In-Reply-To: <38109.rc178271058@nixpkgs.nixlore.dev>
References: <38109@nixpkgs.nixlore.dev> <38109.rc178271058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38109#discussion_r178271213
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7425,6 +7425,7 @@ with pkgs;
>    ansible_2_2 = callPackage ../tools/admin/ansible/2.2.nix {};
>    ansible_2_3 = callPackage ../tools/admin/ansible/2.3.nix {};
>    ansible_2_4 = callPackage ../tools/admin/ansible/2.4.nix {};
> +  ansible_2_5 = callPackage ../tools/admin/ansible/2.5.nix {};

We should clean up some older versions. I have no idea which ones to drop, that the maintainers should look into.
