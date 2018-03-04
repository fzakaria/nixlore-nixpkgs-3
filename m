From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Sun, 04 Mar 2018 10:37:14 +0000
Message-ID: <36281.rc172044166@nixpkgs.nixlore.dev>
In-Reply-To: <36281.rc172038962@nixpkgs.nixlore.dev>
References: <36281@nixpkgs.nixlore.dev> <36281.rc172038962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36281#discussion_r172044166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,28 +1,51 @@
> [...]
> +, yubikey-personalization
> +, libXi
> +, qtx11extras
> +
> +, withKeePassBrowser ? true
> +, withKeePassHTTP ? false
> +, withKeePassNetworking ? false
> +, withKeePassSSHAgent ? false

The default is not every useful. It also disable `WITH_XC_BROWSER`.
