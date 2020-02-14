From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Fri, 14 Feb 2020 20:57:16 +0000
Message-ID: <79452.rc379641053@nixpkgs.nixlore.dev>
In-Reply-To: <79452.patch.b4dcb8fa4aa4@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.patch.b4dcb8fa4aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379641053
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "15ffq6nh66m99vwfinq7vzipna43pgwmp5zqpsmipp2b1mgkrksc";
> +  };
> +
> +  propagatedBuildInputs = [ ruamel_yaml ifconfig-parser xmltodict ];
> +
> +  meta = with stdenv.lib; {
> +    description = "This tool serializes the output of popular command line tools and filetypes to structured JSON output.";
> +    homepage = https://github.com/kellyjonbrazil/jc;

```suggestion
    homepage = "https://github.com/kellyjonbrazil/jc";
```
