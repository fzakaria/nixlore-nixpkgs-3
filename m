From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: init at alpha-0.5.1
Date: Tue, 05 May 2020 12:31:46 +0000
Message-ID: <76519.rc420071839@nixpkgs.nixlore.dev>
In-Reply-To: <76519.patch.4752e21de0c6@nixpkgs.nixlore.dev>
References: <76519@nixpkgs.nixlore.dev> <76519.patch.4752e21de0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76519#discussion_r420071839
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pkgconfig
> +, openssl
> +, dbus
> +, sqlite
> +, file
> +, gzip
> +, notmuch
> +, withNotmuch ? true

Can you leave a comment about what "withNotmuch" changes? Is it using Notmuch as a mail backend?
