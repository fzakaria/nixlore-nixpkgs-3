From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: add installCheck phase
Date: Wed, 28 Sep 2016 07:32:47 +0000
Message-ID: <19027.rc80857221@nixpkgs.nixlore.dev>
In-Reply-To: <19027.rc80855479@nixpkgs.nixlore.dev>
References: <19027@nixpkgs.nixlore.dev> <19027.rc80855479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19027#discussion_r80857221
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -988,6 +988,42 @@ set debug-file-directory ~/.nix-profile/lib/debug
> 
>  </section>
> 
> +<section xml:id="ssec-installCheck-phase"><title>The installCheck phase</title>
> +
> +<para>The installCheck phase checks whether the the package was installed

Fixed, thanks!
