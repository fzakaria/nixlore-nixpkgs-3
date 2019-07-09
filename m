From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isoweek: init at 1.3.3
Date: Tue, 09 Jul 2019 14:28:45 +0000
Message-ID: <64526.rc301617459@nixpkgs.nixlore.dev>
In-Reply-To: <64526.patch.669d55c14165@nixpkgs.nixlore.dev>
References: <64526@nixpkgs.nixlore.dev> <64526.patch.669d55c14165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64526#discussion_r301617459
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isoweek/default.nix b/pkgs/development/python-modules/isoweek/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1s7zsf0pab0l9gn6456qadnz5i5h90hafcjwnhx5mq23qjxggwvk";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "The module provide the class Week. Instances represent specific weeks spanning Monday to Sunday.";
> +    homepage = https://github.com/gisle/isoweek;

```suggestion
    homepage = "https://github.com/gisle/isoweek";
```
Hint: We're probably going to deprecate unquotes URL syntax when RFC 45 is approved.
