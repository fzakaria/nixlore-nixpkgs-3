From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20190413 -> 20190801
Date: Mon, 10 Feb 2020 19:22:00 +0000
Message-ID: <77676.rc377265797@nixpkgs.nixlore.dev>
In-Reply-To: <77676.rc372235944@nixpkgs.nixlore.dev>
References: <77676@nixpkgs.nixlore.dev> <77676.rc372235944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77676#discussion_r377265797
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

You were right, it's fine.
