From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.untangle: init at 1.1.1
Date: Thu, 30 Jan 2020 10:15:15 +0000
Message-ID: <78693.rc372862604@nixpkgs.nixlore.dev>
In-Reply-To: <78693.rc372479997@nixpkgs.nixlore.dev>
References: <78693@nixpkgs.nixlore.dev> <78693.rc372479997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78693#discussion_r372862604
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/untangle/default.nix b/pkgs/development/python-modules/untangle/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "untangle";
> +  version = "1.1.1";
> +  
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e7cfa1ad57707e6b74cfea8b9fc50f7cbe9bbaf18401cc9d72192002bcd80bcb";
> +  };
> +

Good point, did not see that tests were simply omitted.
Let me review my other PRs as well and update accordingly.
