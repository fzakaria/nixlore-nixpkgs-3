From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.annexremote: init at 1.3.1
Date: Sun, 14 Apr 2019 11:34:17 +0000
Message-ID: <59463.rc275152388@nixpkgs.nixlore.dev>
In-Reply-To: <59463.patch.7a7ec744d7fb@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev> <59463.patch.7a7ec744d7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463#discussion_r275152388
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "058d39fd59db165f0014601da1ba9ecde7614de87eef3061e9ea0b1dd096a9cd";
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  meta = with stdenv.lib; {
> +    description = "git annex special remotes made easy";

```suggestion
    description = "Helper module to easily develop git-annex remotes";
```
seems like a better description and is capitalized as required.
