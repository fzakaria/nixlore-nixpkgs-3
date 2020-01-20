From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Mon, 20 Jan 2020 00:24:47 +0000
Message-ID: <78051.rc368336495@nixpkgs.nixlore.dev>
In-Reply-To: <78051.rc368326329@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.rc368326329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368336495
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
> @@ -18,6 +18,9 @@ with lib;
>          description = ''
>            Whether to enable at-spi2-core, a service for the Assistive Technologies
>            available on the GNOME platform.
> +
> +          Enable this if you get the error or warning
> +          <literal>The name org.a11y.Bus was not provided by any .service files</literal>.

well, it would have saved me from 10 minutes of random internet search, that’s for sure
