From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HTSeq: init at 0.11.2
Date: Wed, 02 Oct 2019 19:59:52 +0000
Message-ID: <70237.rc330742983@nixpkgs.nixlore.dev>
In-Reply-To: <70237.patch.701a4901e93d@nixpkgs.nixlore.dev>
References: <70237@nixpkgs.nixlore.dev> <70237.patch.701a4901e93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70237#discussion_r330742983
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HTSeq/default.nix b/pkgs/development/python-modules/HTSeq/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "65c4c13968506c7df92e97124df96fdd041c4476c12a548d67350ba8b436bcfc";
> +  };
> +
> +  buildInputs = [ cython numpy pysam ];
> +  propagatedBuildInputs = [ numpy pysam matplotlib ];
> +
> +  meta = with stdenv.lib; {

a description would be very nice
