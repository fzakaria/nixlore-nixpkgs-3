From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Sat, 19 Oct 2019 16:31:58 +0000
Message-ID: <71304.rc336744236@nixpkgs.nixlore.dev>
In-Reply-To: <71304.rc336561160@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev> <71304.rc336561160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#discussion_r336744236
X-GitHub-Login: thorstenweber83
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

fixed
