From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Tue, 25 Oct 2016 08:11:53 +0000
Message-ID: <19833.rc84850151@nixpkgs.nixlore.dev>
In-Reply-To: <19833.patch.9431130f4bae@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.patch.9431130f4bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r84850151
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19260,11 +19260,16 @@ in modules // {
>        sha256 = "0hqsap82zklhi5fxhc69kxrwzb0g9566f7sdpz7f9gyxkmyam839";
>      };
>  
> -    propagatedBuildInputs = with self; [ pkgs.curl pkgs.openssl ];
> +    propagatedBuildInputs = with self; [ pkgs.curl pkgs.openssl.out ];

changes here need to be in a separate commit
