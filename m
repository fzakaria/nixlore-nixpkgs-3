From: "winpat" <winpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygrok: init at 1.0.0
Date: Sun, 08 Dec 2019 13:41:33 +0000
Message-ID: <75105.rc355187106@nixpkgs.nixlore.dev>
In-Reply-To: <75105.rc355151831@nixpkgs.nixlore.dev>
References: <75105@nixpkgs.nixlore.dev> <75105.rc355151831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75105#discussion_r355187106
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygrok/default.nix b/pkgs/development/python-modules/pygrok/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1bqhb1pyd2c9rgbc4pjhf673x23hmcdsx1lxximbgsm01cy5wqxf";
> +  };
> +
> +  propagatedBuildInputs = [ regex ];
> +

@jonringer Thank you for your feedback. 

I switched to the GitHub release tarball and have overwritten the checkPhase to run the test suite.
