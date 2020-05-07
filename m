From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] safety-cli: init at 0.5.1
Date: Thu, 07 May 2020 06:07:04 +0000
Message-ID: <87163.rc421259710@nixpkgs.nixlore.dev>
In-Reply-To: <87163.patch.1eea487ca8cf@nixpkgs.nixlore.dev>
References: <87163@nixpkgs.nixlore.dev> <87163.patch.1eea487ca8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87163#discussion_r421259710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description = "A parser for Python dependency files";
> +    homepage = "https://github.com/pyupio/safety";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Please make a separate commit adding yourself as a maintainer:

````
maintainers: add thomasdesr
```
