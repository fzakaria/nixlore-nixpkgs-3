From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksmoothdock: init at 6.3 stable
Date: Thu, 04 Jun 2020 18:45:49 +0000
Message-ID: <88204.rc435476750@nixpkgs.nixlore.dev>
In-Reply-To: <88204.patch.ab33142c5438@nixpkgs.nixlore.dev>
References: <88204@nixpkgs.nixlore.dev> <88204.patch.ab33142c5438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88204#discussion_r435476750
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, mkDerivation
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +, extra-cmake-modules
> +, kactivities
> +, qtbase
> +}:

```suggestion
}:

```
