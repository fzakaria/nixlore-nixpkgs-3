From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add keysmith
Date: Wed, 03 Jun 2020 05:13:11 +0000
Message-ID: <88614.rc434311792@nixpkgs.nixlore.dev>
In-Reply-To: <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
References: <88614@nixpkgs.nixlore.dev> <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88614#discussion_r434311792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keysmith/default.nix b/pkgs/tools/security/keysmith/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, qtbase
> +, qtquickcontrols2
> +, kirigami2
> +, oathToolkit
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "Keysmith";

generally all lower case
```suggestion
  pname = "keysmith";
```
