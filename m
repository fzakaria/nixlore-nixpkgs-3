From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencascade-occt: init at 7.3.0p2
Date: Sun, 17 Feb 2019 19:46:38 +0000
Message-ID: <55561.rc257519892@nixpkgs.nixlore.dev>
In-Reply-To: <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev> <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561#discussion_r257519892
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +let version = "7.3.0";
> +    patch = "p2";
> +    commit = "V7_3_0p2";
> +
> +in stdenv.mkDerivation {
> +
> +  name = "opencascade-${version}${patch}";

```suggestion
  name = "opencascade-occt-${version}";
```
