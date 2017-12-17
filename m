From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: Separate profiles
Date: Sun, 17 Dec 2017 22:07:50 +0000
Message-ID: <32776.rc157381513@nixpkgs.nixlore.dev>
In-Reply-To: <32776.patch.0d9ce1cb588c@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev> <32776.patch.0d9ce1cb588c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776#discussion_r157381513
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-generate-config.xml b/nixos/doc/manual/man-nixos-generate-config.xml
> @@ -155,7 +155,7 @@ look like this:
>  
>  {
>    imports =
> -    [ &lt;nixos/modules/installer/scan/not-detected.nix>
> +    [ &lt;nixos/profiles/installer/scan/not-detected.nix>

Would you mind changing the `>` to a `&gt;`?
