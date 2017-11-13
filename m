From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Mon, 13 Nov 2017 22:16:52 +0000
Message-ID: <31626.rc150682488@nixpkgs.nixlore.dev>
In-Reply-To: <31626.patch.898090f25b34@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev> <31626.patch.898090f25b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#discussion_r150682488
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoSha256 = "1197hp6d4z14j0r22bvw9ly294li0ivg6yfql4lgi27hbvzag71h";
> +
> +  meta = with stdenv.lib; {
> +    description = "Very resource-friendly and feature-rich replacement for i3status, written in Rust";
> +    homepage = https://github.com/greshake/i3status-rust;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.tailhook ];

Are you volunteering @tailhook as the maintainer? Generally we'd ask you add yourself to the maintainer list (in lib/maintainers.nix) and put your own name here :)
