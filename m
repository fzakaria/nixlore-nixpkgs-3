From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Wed, 09 Oct 2019 11:56:04 +0000
Message-ID: <70403.rc332970960@nixpkgs.nixlore.dev>
In-Reply-To: <70403.patch.e2c8c1aa1e98@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev> <70403.patch.e2c8c1aa1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#discussion_r332970960
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7152,6 +7152,12 @@
> [...]
>      name = "Eric Bailey";
>    };
> +  Yumasi = {
> +    email = "gpagnoux@gmail.com";
> +    github = "Yumasi";
> +    githubId = 24368641;
> +    name = "Guillaume Pagnoux";
> +  };

You can add a public key (which I see you already use to sign your commits) to your maintainer entry in the format:

```nix
keys = [{
  longkeyid = "keytype/0xXXXXXXXXXXXXXXXX";
  fingerprint = "XXXX XXXX XXXX XXXX XXXX  XXXX XXXX XXXX XXXX XXXX";
}];
```
