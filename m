From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: Separate profiles
Date: Mon, 18 Dec 2017 10:32:09 +0000
Message-ID: <32776.rc157448216@nixpkgs.nixlore.dev>
In-Reply-To: <32776.rc157381457@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev> <32776.rc157381457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776#discussion_r157448216
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles b/nixos/modules/profiles
> @@ -0,0 +1 @@
> +../profiles/

I can replace the symlinks with stubs that warn + import.
