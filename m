From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Thu, 10 Oct 2019 09:13:40 +0000
Message-ID: <70763.rc333411553@nixpkgs.nixlore.dev>
In-Reply-To: <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev> <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#discussion_r333411553
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/envelope/default.nix b/pkgs/applications/office/envelope/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "envelope";
> +  version = "0.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "cjfloss";
> +    repo = "envelope";

```suggestion
    repo = pname;
```
