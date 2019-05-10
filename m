From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: add my gpg key info (@dtzWill), fix email
Date: Fri, 10 May 2019 06:50:03 +0000
Message-ID: <61220.rc282764583@nixpkgs.nixlore.dev>
In-Reply-To: <61220.patch.5a07dafc4ad3@nixpkgs.nixlore.dev>
References: <61220@nixpkgs.nixlore.dev> <61220.patch.5a07dafc4ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61220#discussion_r282764583
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1354,9 +1354,13 @@
> [...]
>    dtzWill = {
> -    email = "nix@wdtz.org";
> +    email = "w@wdtz.org";
>      github = "dtzWill";
>      name = "Will Dietz";
> +    keys = [{
> +      longkeyid = "rsa4096/0xFD42C7D0D41494C8";
> +      fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8";

How come this fingerprint doesn't match the key used to sign this commit?
