From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 03 Apr 2026 10:21:20 +0000
Message-ID: <506145.rc3032336344@nixpkgs.nixlore.dev>
In-Reply-To: <506145.rc3032028738@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev> <506145.rc3032028738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#discussion_r3032336344
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403102120.gHsLsBZiSNWRyvInj78sU98o7j5yh7BM3qPAYpK5rP0@z>

> diff --git a/pkgs/by-name/me/meta-package-manager/package.nix b/pkgs/by-name/me/meta-package-manager/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "meta-package-manager";
> +  version = "6.2.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Done at:
- https://github.com/NixOS/nixpkgs/pull/506145/changes#diff-18ed56ca39596fceafd2c147ef17f3dcea1d77f4b3fb5f2cd5be6eb34c3cf1b5R22
- https://github.com/NixOS/nixpkgs/pull/506145/changes#diff-79f75b2022f3b25dfa5475b76c26ffdf4f1e2bca57b83a22fb5476499538606fR14
- https://github.com/NixOS/nixpkgs/pull/506145/changes#diff-7a96244b381d36e256c74ce498d8a8a50461d15fff302d712627afa12be19849R12
