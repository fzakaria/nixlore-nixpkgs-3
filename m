From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.django-jsonfield: init at 1.0.1
Date: Thu, 07 Feb 2019 00:10:33 +0000
Message-ID: <55028.rc254504156@nixpkgs.nixlore.dev>
In-Reply-To: <55028.patch.9f20cde6d8a7@nixpkgs.nixlore.dev>
References: <55028@nixpkgs.nixlore.dev> <55028.patch.9f20cde6d8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55028#discussion_r254504156
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-jsonfield/default.nix b/pkgs/development/python-modules/django-jsonfield/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # one test is failing :(
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "JSON field for django models";
> +    homepage = http://bitbucket.org/schinckel/django-jsonfield/;
> +    maintainers = with maintainers; [ peterromfeldhk ];
> +    # license = with licenses; [ ??? ]; # not sure what license that is

See https://bitbucket.org/schinckel/django-jsonfield/src/29e73b1544eb94e2e5b31943b6d96dab18ef7037/setup.py?at=default&fileviewer=file-view-default#setup.py-19

You can also open an issue for clarification.
