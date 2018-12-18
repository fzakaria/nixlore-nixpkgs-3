From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add sepaxml & fints
Date: Tue, 18 Dec 2018 14:19:13 +0000
Message-ID: <52486.rc242553609@nixpkgs.nixlore.dev>
In-Reply-To: <52486.r186089197@nixpkgs.nixlore.dev>
References: <52486@nixpkgs.nixlore.dev> <52486.r186089197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52486#discussion_r242553609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sepaxml/default.nix b/pkgs/development/python-modules/sepaxml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0jhj8fa0lbyaw15q485kyyli9qgrmqr47a6z6pgqm40kwmjghiyc";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ ];

drop this line
