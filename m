From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20190413 -> 20190801
Date: Wed, 29 Jan 2020 08:03:48 +0000
Message-ID: <77676.rc372235944@nixpkgs.nixlore.dev>
In-Reply-To: <77676.patch.c2282fbb0358@nixpkgs.nixlore.dev>
References: <77676@nixpkgs.nixlore.dev> <77676.patch.c2282fbb0358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77676#discussion_r372235944
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuninameslist/default.nix b/pkgs/development/libraries/libuninameslist/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "libuninameslist";
> +  version = "20190701";
> +
> +  src = fetchFromGitHub {
> +    owner = "fontforge";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256:034c8clnskvqbwyiq7si4dad1kbngi3jmnrj064i39msqixmpdzb";

not sure whether we allow SRI hashes in Nixpkgs yet. I think that will be fine after 20.03, but I may be wrong.
