From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-file-browser: init at 1.1.1
Date: Sun, 26 Apr 2020 11:48:54 +0000
Message-ID: <86052.rc415291198@nixpkgs.nixlore.dev>
In-Reply-To: <86052.patch.8d53a63e7f06@nixpkgs.nixlore.dev>
References: <86052@nixpkgs.nixlore.dev> <86052.patch.8d53a63e7f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86052#discussion_r415291198
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-file-browser/default.nix b/pkgs/applications/misc/rofi-file-browser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofi-file-browser-extended";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "marvinkreis";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
