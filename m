From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mypaint: 1.1.0 -> 1.2.1
Date: Sat, 01 Jul 2017 23:01:18 +0000
Message-ID: <27004.rc125170545@nixpkgs.nixlore.dev>
In-Reply-To: <27004.rc125165374@nixpkgs.nixlore.dev>
References: <27004@nixpkgs.nixlore.dev> <27004.rc125165374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27004#discussion_r125170545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mypaint/default.nix b/pkgs/applications/graphics/mypaint/default.nix
> @@ -1,41 +1,40 @@
> [...]
>    name = "mypaint-${version}";
> -  version = "1.1.0";
> +  version = "1.2.1";
>  
> -  src = fetchurl {
> -    url = "http://download.gna.org/mypaint/${name}.tar.bz2";
> -    sha256 = "0f7848hr65h909c0jkcx616flc0r4qh53g3kd1cgs2nr1pjmf3bq";
> +  src = fetchgit {

`fetchFromGitHub` does not seem to recognize the submodule for me.
