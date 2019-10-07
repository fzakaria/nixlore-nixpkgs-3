From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 19.09 zhf mark broken
Date: Mon, 07 Oct 2019 15:55:24 +0000
Message-ID: <70645.rc332100379@nixpkgs.nixlore.dev>
In-Reply-To: <70645@nixpkgs.nixlore.dev>
References: <70645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70645#discussion_r332100379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cufflinks/default.nix b/pkgs/development/python-modules/cufflinks/default.nix
> @@ -55,5 +55,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/santosjorge/cufflinks";
>      license = licenses.mit;
>      maintainers = with maintainers; [ globin ];
> +    broken = true;

backported fix https://github.com/NixOS/nixpkgs/commit/f364b997a18b29b043b169ca7083dab81c6b88ec
