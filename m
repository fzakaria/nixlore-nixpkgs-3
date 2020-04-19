From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: init at 1.0.2
Date: Sun, 19 Apr 2020 16:39:23 +0000
Message-ID: <75042.rc410942929@nixpkgs.nixlore.dev>
In-Reply-To: <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
References: <75042@nixpkgs.nixlore.dev> <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75042#discussion_r410942929
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oq/default.nix b/pkgs/development/tools/oq/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "oq";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Blacksmoke16";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0wc1wdvqybgybq09dr78b93mdyvr7avya5w8kffbv8p4i9yyrfn4";

```suggestion
    sha256 = "0sf6rb5b6g7gzyq11l5868p3a1s5z8432swlpv457bfbbnbg6j6q";
```
