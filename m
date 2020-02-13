From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Thu, 13 Feb 2020 23:00:12 +0000
Message-ID: <79876.rc379167129@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc378740330@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc378740330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379167129
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25931,4 +25931,5 @@ in
>  
>    quartus-prime-lite = callPackage ../applications/editors/quartus-prime {};
>  
> +  drawing = callPackage ../applications/graphics/drawing { };

moved
