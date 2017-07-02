From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mypaint: 1.1.0 -> 1.2.1
Date: Sun, 02 Jul 2017 08:31:36 +0000
Message-ID: <27004.rc125177345@nixpkgs.nixlore.dev>
In-Reply-To: <27004.rc125165374@nixpkgs.nixlore.dev>
References: <27004@nixpkgs.nixlore.dev> <27004.rc125165374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27004#discussion_r125177345
X-GitHub-Login: FRidh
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

pass `fetchSubmodules = true;`
