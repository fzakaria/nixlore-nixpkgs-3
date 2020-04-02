From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 4.2.2 -> 4.3, introduce new dependency
Date: Thu, 02 Apr 2020 17:42:20 +0000
Message-ID: <84097.rc402497308@nixpkgs.nixlore.dev>
In-Reply-To: <84097.rc402462417@nixpkgs.nixlore.dev>
References: <84097@nixpkgs.nixlore.dev> <84097.rc402462417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84097#discussion_r402497308
X-GitHub-Login: matthiasbeyer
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

no.
