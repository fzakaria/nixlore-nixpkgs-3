From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rq: init at 1.1.0
Date: Wed, 10 Jul 2019 12:32:01 +0000
Message-ID: <64525.rc302039169@nixpkgs.nixlore.dev>
In-Reply-To: <64525.rc301798781@nixpkgs.nixlore.dev>
References: <64525@nixpkgs.nixlore.dev> <64525.rc301798781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64525#discussion_r302039169
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rx8xji473ggmcy40v7lh0a69j4nrb4qrp4kp1766qg0swp37pi2";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  buildInputs = [ mock ];

Sorry! I wasn't quite sure, what does this line do, but thought that it's necessary :man_facepalming:
