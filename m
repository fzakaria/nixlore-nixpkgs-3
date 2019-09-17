From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudatoolkit: add 10.1.243
Date: Tue, 17 Sep 2019 14:03:38 +0000
Message-ID: <68954.rc325185560@nixpkgs.nixlore.dev>
In-Reply-To: <68954.rc325108914@nixpkgs.nixlore.dev>
References: <68954@nixpkgs.nixlore.dev> <68954.rc325108914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68954#discussion_r325185560
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2473,7 +2473,8 @@ in
>      cudatoolkit_9_1
>      cudatoolkit_9_2
>      cudatoolkit_10
> -    cudatoolkit_10_0;
> +    cudatoolkit_10_0
> +    cudatoolkit_10_1;
>  
>    cudatoolkit = cudatoolkit_9;

done
