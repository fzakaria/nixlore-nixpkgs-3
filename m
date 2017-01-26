From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 15:35:47 +0000
Message-ID: <16654.rc98018953@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97974750@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97974750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98018953
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1609.xml b/nixos/doc/manual/release-notes/rl-1609.xml
> @@ -202,7 +202,7 @@ following incompatible changes:</para>
> 
>    <listitem>
>      <para>The directory container setuid wrapper programs,
> -    <filename>/var/setuid-wrappers</filename>, <link
> +    <filename>/var/permissions-wrappers</filename>, <link

(related, I think we should add an item to `rl-1703.xml`).
