From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 19.09 zhf mark broken
Date: Mon, 07 Oct 2019 15:54:18 +0000
Message-ID: <70645.rc332099755@nixpkgs.nixlore.dev>
In-Reply-To: <70645@nixpkgs.nixlore.dev>
References: <70645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70645#discussion_r332099755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
> @@ -94,6 +94,7 @@ in {
>        description = "ZNC FiSH module";
>        homepage = https://github.com/dctrwatson/znc-fish;
>        maintainers = [ stdenv.lib.maintainers.offline ];
> +      broken = true;

znc backported fix https://github.com/NixOS/nixpkgs/commit/cc25b7a7bd17624daf4f7f60a99f8dc8266215c0
