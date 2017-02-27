From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: init at 0.11
Date: Mon, 27 Feb 2017 07:33:58 +0000
Message-ID: <23134.rc103148248@nixpkgs.nixlore.dev>
In-Reply-To: <23134.patch.5abc164e2d9a@nixpkgs.nixlore.dev>
References: <23134@nixpkgs.nixlore.dev> <23134.patch.5abc164e2d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23134#discussion_r103148248
X-GitHub-Login: Mic92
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

do you want to maintain this package?
