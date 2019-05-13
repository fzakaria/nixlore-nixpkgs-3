From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Mon, 13 May 2019 05:49:50 +0000
Message-ID: <61321.rc283194014@nixpkgs.nixlore.dev>
In-Reply-To: <61321.rc283112468@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.rc283112468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r283194014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -14,40 +14,19 @@
> [...]
> +  version = "242";
>    name = "systemd-${version}";
>  
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
> -    owner = "NixOS";
> +    owner = "andir";

Maybe you can also get commit access to our systemd fork.
