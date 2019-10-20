From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 19:54:27 +0000
Message-ID: <71453.rc336794151@nixpkgs.nixlore.dev>
In-Reply-To: <71453.patch.d012adcea251@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev> <71453.patch.d012adcea251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#discussion_r336794151
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -1,29 +1,29 @@
> [...]
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "3.1.0";
> -  # rev is the 3.1.0 commit, mainly for kustomize version command output
> -  rev = "95f3303493fdea243ae83b767978092396169baf";
> +  version = "3.3.1";
> +  # rev is the 3.3.1 commit, mainly for kustomize version command output
> +  # rev = "f2ac5a2d0df13c047fb20cbc12ef1a3b41ce2dad";

in order to make suggestion below work you need to uncomment this.

```suggestion
  rev = "f2ac5a2d0df13c047fb20cbc12ef1a3b41ce2dad";
```
