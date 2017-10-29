From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:00:21 +0000
Message-ID: <30922.rc147577641@nixpkgs.nixlore.dev>
In-Reply-To: <30922.patch.208e5c99c46f@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.patch.208e5c99c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147577641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyte/default.nix b/pkgs/development/python-modules/pyte/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1an54hvyjm8gncx8cgabz9mkpgjkdb0bkyjlkh7g7f94nr3wnfl7";
> +  };
> +
> +  propagatedBuildInputs = [ wcwidth ];
> +
> +  buildInputs = [ pytest pytestrunner ];

checkInputs
