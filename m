From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimer: init at 1.12.0
Date: Wed, 01 Jan 2020 03:37:17 +0000
Message-ID: <75029.rc362300894@nixpkgs.nixlore.dev>
In-Reply-To: <75029.rc354980949@nixpkgs.nixlore.dev>
References: <75029@nixpkgs.nixlore.dev> <75029.rc354980949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75029#discussion_r362300894
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/heimer/default.nix b/pkgs/applications/misc/heimer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +mkDerivation rec {
> +  pname = "heimer";
> +  version = "1.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "juzzlin";
> +    repo = pname;
> +    rev = "refs/tags/${version}";

(see comment below for response, sorry-- but in short, pushed commit fixing to just be `rev = version`)
