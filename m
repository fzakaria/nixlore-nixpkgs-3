From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Fri, 18 Oct 2019 15:55:50 +0000
Message-ID: <71304.rc336561160@nixpkgs.nixlore.dev>
In-Reply-To: <71304.patch.b90f385aae2a@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev> <71304.patch.b90f385aae2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#discussion_r336561160
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aqbanking/gwenhywfar.nix b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
> @@ -10,22 +10,18 @@
> [...]
> +    owner = "aqbanking";
> +    repo = "gwenhywfar";
> +    rev = version;
> +    sha256 = "0ndr2vpp4kikpg0w5fdclxgbsxqz1jygazd4ll8r2asx4jdz54lx";
>    };
>  
> -  configureFlags = [
> +    configureFlags = [

Nitpick: Indentation

```suggestion
  configureFlags = [
```
