From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 4.2.2 -> 4.3, introduce new dependency
Date: Thu, 02 Apr 2020 16:52:07 +0000
Message-ID: <84097.rc402462417@nixpkgs.nixlore.dev>
In-Reply-To: <84097.patch.ef4797499184@nixpkgs.nixlore.dev>
References: <84097@nixpkgs.nixlore.dev> <84097.patch.ef4797499184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84097#discussion_r402462417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix b/pkgs/development/python-modules/flask-reverse-proxy-fix/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "Python Flask middleware for applications running under a reverse proxy";
> +    maintainers = with maintainers; [ matthiasbeyer ];
> +    homepage = "https://github.com/antarctica/flask-reverse-proxy-fix";
> +
> +    license = {
> +      fullName = "Open Government Licence";
> +      url = "http://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/";
> +    };

did you want to add this to lib.licenses?
