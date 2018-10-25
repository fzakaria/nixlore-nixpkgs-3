From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 13:43:35 +0000
Message-ID: <47684.rc228177754@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc228156294@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc228156294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228177754
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
>                  );
>      }).config.system.build;
>  
> +
> +  /*
> +   * Run a NixOS VM network test.
> +   *
> +   * This is equivalent to  import ./make-test.nix  from the NixOS manual

We don't really have a syntax for comments, but why not :)
