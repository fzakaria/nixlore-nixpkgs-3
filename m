From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:00:51 +0000
Message-ID: <30922.rc147577654@nixpkgs.nixlore.dev>
In-Reply-To: <30922.patch.11bba268fe88@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.patch.11bba268fe88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147577654
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vljmw3sy6lrqahhpyg4gk13mzcx3mwhvg8s41698ms3cpgkjipc";
> +  };
> +
> +  propagatedBuildInputs = [ blessings wcwidth pyte ];
> +
> +  buildInputs = [ nose mock pytest ];

checkInputs
