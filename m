From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_5: init at 2.5.0
Date: Sat, 31 Mar 2018 12:11:46 +0000
Message-ID: <38109.rc178430734@nixpkgs.nixlore.dev>
In-Reply-To: <38109.rc178271058@nixpkgs.nixlore.dev>
References: <38109@nixpkgs.nixlore.dev> <38109.rc178271058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38109#discussion_r178430734
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7425,6 +7425,7 @@ with pkgs;
>    ansible_2_2 = callPackage ../tools/admin/ansible/2.2.nix {};
>    ansible_2_3 = callPackage ../tools/admin/ansible/2.3.nix {};
>    ansible_2_4 = callPackage ../tools/admin/ansible/2.4.nix {};
> +  ansible_2_5 = callPackage ../tools/admin/ansible/2.5.nix {};

@jgeerds @joamaki can you have a look into this?
