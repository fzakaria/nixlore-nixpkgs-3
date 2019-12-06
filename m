From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.polyline: init at 1.4.0
Date: Fri, 06 Dec 2019 08:41:30 +0000
Message-ID: <75071.rc354717576@nixpkgs.nixlore.dev>
In-Reply-To: <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
References: <75071@nixpkgs.nixlore.dev> <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75071#discussion_r354717576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyline/default.nix b/pkgs/development/python-modules/polyline/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/hicsail/polyline;
> +    license = lib.licenses.mit;
> +    description = "A Python implementation of Google's Encoded Polyline Algorithm Format.";
> +    longDescription = "polyline is a Python implementation of Google's Encoded Polyline Algorithm Format (http://goo.gl/PvXf8Y). It is essentially a port of https://github.com/mapbox/polyline built with Python 2 and 3 support in mind.";
> +    maintainers = with lib.maintainers; [ ersin ];

```suggestion
    maintainers = with maintainers; [ ersin ];
```
