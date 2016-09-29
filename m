From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bean-add: init at 76945c320e6f028223e4420956c80c421c4fe74a
Date: Thu, 29 Sep 2016 16:38:03 +0000
Message-ID: <19083.rc81179883@nixpkgs.nixlore.dev>
In-Reply-To: <19083.patch.fe726ca7336c@nixpkgs.nixlore.dev>
References: <19083@nixpkgs.nixlore.dev> <19083.patch.fe726ca7336c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19083#discussion_r81179883
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
> @@ -0,0 +1,37 @@
> [...]
> +    url = "https://github.com/simon-v/bean-add/";
> +    rev = "76945c320e6f028223e4420956c80c421c4fe74a";
> +    sha256 = "0dslzaimfwqvwz4z1qlmjvr5gklfd9n6hbsghl375ndfj8qgql1y";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ readline ];
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];

drop this
