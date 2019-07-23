From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Tue, 23 Jul 2019 17:44:52 +0000
Message-ID: <65035.rc306448624@nixpkgs.nixlore.dev>
In-Reply-To: <65035.rc306447483@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.rc306447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r306448624
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysparse/default.nix b/pkgs/development/python-modules/pysparse/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "1d5dw3cyf4b58rw72x5kg82j7x19dkiq6axffsgzyf7xj0vny1lr";
> +  };
> +
> +  hardeningDisable = [ "all" ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    blas

Good catch, yes it does.
