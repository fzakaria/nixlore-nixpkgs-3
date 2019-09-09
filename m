From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: 2.16 -> 2.33
Date: Mon, 09 Sep 2019 20:21:12 +0000
Message-ID: <68234.rc322435688@nixpkgs.nixlore.dev>
In-Reply-To: <68234.rc322230070@nixpkgs.nixlore.dev>
References: <68234@nixpkgs.nixlore.dev> <68234.rc322230070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68234#discussion_r322435688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -1,37 +1,42 @@
> [...]
> -  version = "2.16";
> +  version = "2.33";
> +
> +  src = fetchFromGitHub {
> +    owner = "andersbakken";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "10x3zad1sr1ggg66x0rxbn0bb6dvqgj4wc31qgqghwc0ny4by1j2";

i kicked the can and added rct as a proper package, however, rct now might fail to eval :upside_down_face:
