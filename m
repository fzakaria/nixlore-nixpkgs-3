From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom service: init
Date: Fri, 24 Feb 2017 18:20:30 +0000
Message-ID: <23135.rc103000260@nixpkgs.nixlore.dev>
In-Reply-To: <23135.rc102994904@nixpkgs.nixlore.dev>
References: <23135@nixpkgs.nixlore.dev> <23135.rc102994904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23135#discussion_r103000260
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/earlyoom/default.nix b/pkgs/os-specific/linux/earlyoom/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Early OOM Daemon for Linux";
> +    homepage    = https://github.com/rfjakob/earlyoom;
> +    license     = lib.licenses.mit;
> +    platforms   = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ ];

Not for now. But I'll keep an eye on it, if that's ok.
