From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yubico-client: init at 1.10.0
Date: Thu, 31 Jan 2019 09:11:18 +0000
Message-ID: <54973.rc252584514@nixpkgs.nixlore.dev>
In-Reply-To: <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
References: <54973@nixpkgs.nixlore.dev> <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54973#discussion_r252584514
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.10.0";
> +
> +  disabled = isPyPy;
> +
> +  src = fetchFromGitHub {
> +    owner = "Kami";
> +    repo = "python-${pname}";
> +    rev = "${version}";

```suggestion
    rev = "version";
```
