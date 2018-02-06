From: "y0no" <y0no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 07:37:19 +0000
Message-ID: <34642.rc166206905@nixpkgs.nixlore.dev>
In-Reply-To: <34642.rc166139508@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.rc166139508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166206905
X-GitHub-Login: y0no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  disabled = !(isPy3k);
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "335e432e6cc591437e316ba8c1da935484ca39fc79e595ccf60ccd9166e965f1";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

Why not. What's the difference ?
