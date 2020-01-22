From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: init at 1.1.5
Date: Wed, 22 Jan 2020 09:06:12 +0000
Message-ID: <78040.rc369438566@nixpkgs.nixlore.dev>
In-Reply-To: <78040.patch.e70c8684105f@nixpkgs.nixlore.dev>
References: <78040@nixpkgs.nixlore.dev> <78040.patch.e70c8684105f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78040#discussion_r369438566
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zchunk/default.nix b/pkgs/tools/compression/zchunk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "13sqjslk634mkklnmzdlzk9l9rc6g6migig5rln3irdnjrxvjf69";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

can you add comments as to why the patches are needed, and when they can be removed
