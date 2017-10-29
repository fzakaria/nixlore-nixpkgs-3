From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:10:04 +0000
Message-ID: <30906.rc147572392@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572392
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
> @@ -34,7 +34,7 @@ bundlerEnv rec {
>  
>    meta = with lib; {
>      description = "A monitoring framework that aims to be simple, malleable, and scalable";
> -    homepage    = http://sensuapp.org/;
> +    homepage    = https://sensuapp.org/;
>      license     = with licenses; mit;
>      maintainers = with maintainers; [ theuni ];
>      platforms   = platforms.unix;

👍
