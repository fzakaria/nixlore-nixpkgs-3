From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: init at 2016-09-12
Date: Mon, 19 Sep 2016 00:40:30 +0000
Message-ID: <18751.rc79319369@nixpkgs.nixlore.dev>
In-Reply-To: <18751.patch.52dd3230475e@nixpkgs.nixlore.dev>
References: <18751@nixpkgs.nixlore.dev> <18751.patch.52dd3230475e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18751#discussion_r79319369
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtlwifi_new/default.nix b/pkgs/os-specific/linux/rtlwifi_new/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The newest Realtek rtlwifi codes";
> +    homepage = "https://github.com/lwfinger/rtlwifi_new";
> +    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ tvorog ];
> +    priority = -1;

I'm not sure if this is a good idea..
