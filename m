From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [NixOS-17.09] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Tue, 24 Oct 2017 21:31:28 +0000
Message-ID: <30277.rc146698774@nixpkgs.nixlore.dev>
In-Reply-To: <30277.rc145393088@nixpkgs.nixlore.dev>
References: <30277@nixpkgs.nixlore.dev> <30277.rc145393088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30277#discussion_r146698774
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8304,14 +8304,14 @@ in {
> [...]
>  
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/d/django-tagging/${name}.tar.gz";
> -      sha256 = "03zlbq13rydfh28wh0jk3x3cjk9x6jjmqnx1i3ngjmfwbxf8x6j1";
> +      sha256 = "0617azpmp6jpg3d88v2ir97qrc9aqcs2s9gyvv9bgf2cp55khxhs";
>      };
> -    propagatedBuildInputs = with self; [ django ];
> +    propagatedBuildInputs = with self; [ django_1_8 ];

@FRidh good point. Will you be at NixCon this weekend? If so, it would be cool if you could explain to me how to accomplish this.
