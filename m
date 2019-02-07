From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.django-debug-toolbar: init at 1.11
Date: Thu, 07 Feb 2019 00:13:55 +0000
Message-ID: <55033.rc254504932@nixpkgs.nixlore.dev>
In-Reply-To: <55033.patch.1d11dfb85bc3@nixpkgs.nixlore.dev>
References: <55033@nixpkgs.nixlore.dev> <55033.patch.1d11dfb85bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55033#discussion_r254504932
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ django sqlparse ];
> +
> +  meta = with lib; {
> +    description = "Configurable set of panels that display various debug information";
> +    homepage = https://github.com/jazzband/django-debug-toolbar;
> +    maintainers = with maintainers; [ peterromfeldhk ];
> +    # license = with licenses; [ ??? ]; # not sure what license that is

See https://github.com/jazzband/django-debug-toolbar/blob/master/LICENSE

Looks like [BSD 3 Clause](https://opensource.org/licenses/BSD-3-Clause)
