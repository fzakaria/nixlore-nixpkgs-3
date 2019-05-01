From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: init at 0.23.0
Date: Wed, 01 May 2019 11:45:11 +0000
Message-ID: <60631.rc280052376@nixpkgs.nixlore.dev>
In-Reply-To: <60631.patch.730da939b085@nixpkgs.nixlore.dev>
References: <60631@nixpkgs.nixlore.dev> <60631.patch.730da939b085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60631#discussion_r280052376
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4127,6 +4127,8 @@ in
>  
>    jumanpp = callPackage ../tools/text/jumanpp {};
>  
> +  jump = callPackage ../tools/system/jump {};

I'm not married to where I placed it, so if anyone has a better suggestion I'm all ears.
