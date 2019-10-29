From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libck: init at 0.7.0
Date: Tue, 29 Oct 2019 12:07:56 +0000
Message-ID: <72144.rc340036378@nixpkgs.nixlore.dev>
In-Reply-To: <72144.patch.3519a16e5086@nixpkgs.nixlore.dev>
References: <72144@nixpkgs.nixlore.dev> <72144.patch.3519a16e5086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72144#discussion_r340036378
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libck/default.nix b/pkgs/development/libraries/libck/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ck";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "concurrencykit";
> +    repo = "ck";

```suggestion
    repo = pname;
```
