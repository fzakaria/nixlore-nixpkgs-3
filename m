From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:17:28 +0000
Message-ID: <44571.rc208122105@nixpkgs.nixlore.dev>
In-Reply-To: <44571.rc208120434@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.rc208120434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208122105
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -1,28 +1,29 @@
>  { lib
> -, python
> +, python2

Nice! it worked!
