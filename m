From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.polyline: init at 1.4.0
Date: Fri, 06 Dec 2019 08:41:12 +0000
Message-ID: <75071.rc354717468@nixpkgs.nixlore.dev>
In-Reply-To: <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
References: <75071@nixpkgs.nixlore.dev> <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75071#discussion_r354717468
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyline/default.nix b/pkgs/development/python-modules/polyline/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # Tests have dependencies that are pinned to specific versions, which makes
> +  # builds that run tests unreliable
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/hicsail/polyline;
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
