From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Wed, 30 Oct 2019 21:22:09 +0000
Message-ID: <70995.rc340864567@nixpkgs.nixlore.dev>
In-Reply-To: <70995.rc339356799@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.rc339356799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r340864567
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23190,6 +23190,8 @@ in
>  
>    dcm2niix = callPackage ../applications/science/biology/dcm2niix { };
>  
> +  deeptools = python3Packages.callPackage ../applications/science/biology/deeptools { };

thanks for helping out with this, it opened new opportunities to learn about `with`.
