From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 21:42:36 +0000
Message-ID: <79115.rc376818104@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.9bf7d5104710@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.9bf7d5104710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r376818104
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -123,6 +123,14 @@ mapAliases ({
>    firefox-esr-60-unwrapped = firefoxPackages.firefox-esr-60; # 2020-02, remove after 20.03 branchoff
>    icecat                   = firefoxPackages.icecat;         # 2020-02, remove after 20.03 branchoff
>    icecat-unwrapped         = firefoxPackages.icecat;         # 2020-02, remove after 20.03 branchoff
> +  conkeror-unwrapped       = throw ''

```suggestion
  conkeror-unwrapped       = conkeror;
```
