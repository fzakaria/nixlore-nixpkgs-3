From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t: use bundlerApp
Date: Sat, 04 May 2019 13:02:04 +0000
Message-ID: <60516.rc280980997@nixpkgs.nixlore.dev>
In-Reply-To: <60516.patch.b220aa719249@nixpkgs.nixlore.dev>
References: <60516@nixpkgs.nixlore.dev> <60516.patch.b220aa719249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60516#discussion_r280980997
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/t/Gemfile b/pkgs/tools/misc/t/Gemfile
> @@ -1,3 +1,4 @@
>  source "https://rubygems.org"
>  
>  gem 't'
> +gem 'twitter', '~> 6.1.0'

Can we add a reference to https://github.com/sferik/t/issues/402 so we know when we can remove this in future?
