From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add behave
Date: Tue, 29 Aug 2017 07:53:51 +0000
Message-ID: <28628.rc135717530@nixpkgs.nixlore.dev>
In-Reply-To: <28628.patch.55c7ee06d0bf@nixpkgs.nixlore.dev>
References: <28628@nixpkgs.nixlore.dev> <28628.patch.55c7ee06d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28628#discussion_r135717530
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "parse_type";
> +    sha256 = "3dd0b323bafcb8c25e000ce5589042a1c99cba9c3bec77b9f591e46bc9606147";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

what is this patch for? Can you include a comment.
