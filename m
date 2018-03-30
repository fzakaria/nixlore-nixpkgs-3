From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_5: init at 2.5.0
Date: Fri, 30 Mar 2018 10:38:15 +0000
Message-ID: <38109.rc178271058@nixpkgs.nixlore.dev>
In-Reply-To: <38109.patch.cf45cfc58c20@nixpkgs.nixlore.dev>
References: <38109@nixpkgs.nixlore.dev> <38109.patch.cf45cfc58c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38109#discussion_r178271058
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7425,6 +7425,7 @@ with pkgs;
>    ansible_2_2 = callPackage ../tools/admin/ansible/2.2.nix {};
>    ansible_2_3 = callPackage ../tools/admin/ansible/2.3.nix {};
>    ansible_2_4 = callPackage ../tools/admin/ansible/2.4.nix {};
> +  ansible_2_5 = callPackage ../tools/admin/ansible/2.5.nix {};

Why do we have all of these versions?

/cc @FRidh
