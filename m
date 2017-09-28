From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode: init at 2.5
Date: Thu, 28 Sep 2017 07:27:34 +0000
Message-ID: <29891.rc141543745@nixpkgs.nixlore.dev>
In-Reply-To: <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
References: <29891@nixpkgs.nixlore.dev> <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29891#discussion_r141543745
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19224,6 +19224,8 @@ with pkgs;
>  
>    utf8proc = callPackage ../development/libraries/utf8proc { };
>  
> +  unicode-paracode = callPackage ../tools/misc/unicode { };

I have used "unicode-paracode" here because with "unicode" I get
`error: value is a set while a Boolean was expected
`
