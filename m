From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add keysmith
Date: Wed, 03 Jun 2020 05:12:50 +0000
Message-ID: <88614.rc434311689@nixpkgs.nixlore.dev>
In-Reply-To: <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
References: <88614@nixpkgs.nixlore.dev> <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88614#discussion_r434311689
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keysmith/default.nix b/pkgs/tools/security/keysmith/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +, qtbase
> +, qtquickcontrols2
> +, kirigami2
> +, oathToolkit
> +}:

```suggestion
}:

```
