From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_hijack_admin: init at 2.1.5
Date: Sat, 09 Dec 2017 08:06:09 +0000
Message-ID: <32447.rc155916228@nixpkgs.nixlore.dev>
In-Reply-To: <32447.patch.13d46963fced@nixpkgs.nixlore.dev>
References: <32447@nixpkgs.nixlore.dev> <32447.patch.13d46963fced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32447#discussion_r155916228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-hijack-admin/default.nix b/pkgs/development/python-modules/django-hijack-admin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    ${python.interpreter} runtests.py hijack_admin
> +    runHook postCheck
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Admin integration for django-hijack";
> +    homepage = https://github.com/arteria/django-hijack;
> +    license = licenses.mit;

Do you want to maintain this?
