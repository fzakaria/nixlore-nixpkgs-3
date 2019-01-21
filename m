From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 15:53:53 +0000
Message-ID: <54417.rc249501194@nixpkgs.nixlore.dev>
In-Reply-To: <54417.patch.35857b74d16c@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev> <54417.patch.35857b74d16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#discussion_r249501194
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorpcX/default.nix b/pkgs/development/python-modules/aiorpcX/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  disabled = pythonOlder "3.6";
> +
> +  propagatedBuildInputs = [ attrs ];
> +
> +  meta = {
> +    description = "Transport, protocol and framing-independent async RPC client and server implementation.";

```suggestion
    description = "Transport, protocol and framing-independent async RPC client and server implementation";
```
