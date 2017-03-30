From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veracrypt: init at 1.19
Date: Thu, 30 Mar 2017 12:06:45 +0000
Message-ID: <24424.rc108908358@nixpkgs.nixlore.dev>
In-Reply-To: <24424.rc108872788@nixpkgs.nixlore.dev>
References: <24424@nixpkgs.nixlore.dev> <24424.rc108872788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424#discussion_r108908358
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      sed 's/\/usr\/bin\/veracrypt/veracrypt/' Setup/Linux/veracrypt.desktop > $out/share/applications/veracrypt.desktop
> +    '';
> +
> +  meta = {
> +    description = "Free Open-Source filesystem on-the-fly encryption";
> +    homepage = https://veracrypt.codeplex.com/;
> +    license = "VeraCrypt License";
> +    maintainers = null; # TO DEFINE

OK I understand!
So I shall add myself in `lib/maintainers.nix` and update the field in the package, right?
