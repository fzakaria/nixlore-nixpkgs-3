From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Fri, 06 Dec 2019 16:24:13 +0000
Message-ID: <75106.rc354915947@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.b4ea8b0ffbb3@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.b4ea8b0ffbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r354915947
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentencepiece/default.nix b/pkgs/development/libraries/sentencepiece/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchgit
> +, cmake
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sentencepiece";
> +  version = "0.1.84";

this should be a separate commit
```
sentencepiece: init at 0.1.84
```
