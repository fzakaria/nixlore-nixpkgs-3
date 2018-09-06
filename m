From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Thu, 06 Sep 2018 08:19:50 +0000
Message-ID: <46111.rc215535152@nixpkgs.nixlore.dev>
In-Reply-To: <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev> <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#discussion_r215535152
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    longDescription = ''
> +      Monitor a process and trigger a notification.
> +
> +      Never sit and wait for some long-running process to finish. Noti can alert you when it's done. You can receive messages on your computer or phone.
> +
> +      Noti can send notifications on a number of services.
> +
> +                 | macOS | Linux | Windows

Maybe this is a bit _too_ long. ;-) How about cutting everything after "[...] or phone."
