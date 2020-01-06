From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.junit-xml: init at 1.8
Date: Mon, 06 Jan 2020 12:32:46 +0000
Message-ID: <67730.rc363274984@nixpkgs.nixlore.dev>
In-Reply-To: <67730.patch.dcd284850efa@nixpkgs.nixlore.dev>
References: <67730@nixpkgs.nixlore.dev> <67730.patch.dcd284850efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67730#discussion_r363274984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit-xml/default.nix b/pkgs/development/python-modules/junit-xml/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    description = "Creates JUnit XML test result documents that can be read by tools such as Jenkins";
> +    maintainers = with maintainers; [ multun ];
> +    license = licenses.mit;
> +  };

please add a homepage
