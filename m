From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Fri, 01 Feb 2019 03:56:26 +0000
Message-ID: <54976.rc252926997@nixpkgs.nixlore.dev>
In-Reply-To: <54976.rc252583568@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev> <54976.rc252583568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#discussion_r252926997
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msrestazure/default.nix b/pkgs/development/python-modules/msrestazure/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ adal msrest ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "MS: AutoRest: Python Client Runtime - Azure Module";

maybe resolved
