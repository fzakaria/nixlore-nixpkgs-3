From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.untangle: init at 1.1.1
Date: Wed, 29 Jan 2020 14:57:23 +0000
Message-ID: <78693.rc372431359@nixpkgs.nixlore.dev>
In-Reply-To: <78693.rc372286989@nixpkgs.nixlore.dev>
References: <78693@nixpkgs.nixlore.dev> <78693.rc372286989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78693#discussion_r372431359
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/untangle/default.nix b/pkgs/development/python-modules/untangle/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e7cfa1ad57707e6b74cfea8b9fc50f7cbe9bbaf18401cc9d72192002bcd80bcb";
> +  };
> +  
> +  meta = with lib; {
> +    description = "Convert XML documents into Python objects";
> +    homepage = "http://github.com/stchris//untangle";

nice catch, will update.
