From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 17:55:20 +0000
Message-ID: <48048.rc223448951@nixpkgs.nixlore.dev>
In-Reply-To: <48048.rc223444894@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev> <48048.rc223444894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#discussion_r223448951
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "emil-e";
> +    repo  = "rapidcheck";
> +    rev   = "de54478fa35c0d9cea14ec0c5c9dfae906da524c";
> +    sha256 = "0n8l0mlq9xqmpkgcj5xicicd1my2cfwxg25zdy8347dqkl1ppgbs";
> +  };
> +
> +  buildInputs = [ cmake ];

opened a borg issue here https://github.com/NixOS/ofborg/issues/245
