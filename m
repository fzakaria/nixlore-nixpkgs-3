From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Docs: Add chapter on Profiles
Date: Tue, 06 Nov 2018 21:51:28 +0000
Message-ID: <49821.rc231306745@nixpkgs.nixlore.dev>
In-Reply-To: <49821.rc231172896@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev> <49821.rc231172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821#discussion_r231306745
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/demo.xml b/nixos/doc/manual/configuration/profiles/demo.xml
> @@ -0,0 +1,13 @@
> [...]
> +<section xmlns="http://docbook.org/ns/docbook"
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xmlns:xi="http://www.w3.org/2001/XInclude"
> +         version="5.0"
> +         xml:id="sec-profile-demo">
> + <title>Demo</title>
> + <para>
> +  This profile just enables a "demo" user, with password "demo", uid 1000, wheel

We have a special tag for usernames and groupnames? Thanks
