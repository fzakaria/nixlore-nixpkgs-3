From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: init at 1.1.5
Date: Thu, 13 Feb 2020 02:05:29 +0000
Message-ID: <78040.rc378615508@nixpkgs.nixlore.dev>
In-Reply-To: <78040.rc369438566@nixpkgs.nixlore.dev>
References: <78040@nixpkgs.nixlore.dev> <78040.rc369438566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78040#discussion_r378615508
X-GitHub-Login: dtzWill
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

Good call, sorry for not getting to this. See below.
