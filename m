From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wshowkeys: init at 2020-03-29
Date: Tue, 27 Oct 2020 01:51:38 +0000
Message-ID: <83687.rc512368975@nixpkgs.nixlore.dev>
In-Reply-To: <83687.patch.b4bca7b85c16@nixpkgs.nixlore.dev>
References: <83687@nixpkgs.nixlore.dev> <83687.patch.b4bca7b85c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83687#discussion_r512368975
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wshowkeys/default.nix b/pkgs/tools/wayland/wshowkeys/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      Displays keypresses on screen on supported Wayland compositors (requires
> +      wlr_layer_shell_v1 support).
> +      Note: This tool requires root permissions to read input events, but these
> +      permissions are dropped after startup. The NixOS module provides such a
> +      setuid binary (use "programs.wshowkeys.enable = true;").
> +    '';
> +    homepage = "https://git.sr.ht/~sircmpwn/wshowkeys";
> +    license = licenses.mit;

It looks like this thing is both gpl3Only and mit, mixed license.
