From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 17:59:25 +0000
Message-ID: <64692.rc303254788@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.af412fcef480@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.af412fcef480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303254788
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pytest trackpy --ignore trackpy/tests/test_motion.py \
> +                   --ignore trackpy/tests/test_feature_saving.py \
> +                   --ignore trackpy/tests/test_feature.py \
> +                   --ignore trackpy/tests/test_legacy_linking.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "particle-tracking toolkit";

```suggestion
    description = "Particle-tracking toolkit";
```
