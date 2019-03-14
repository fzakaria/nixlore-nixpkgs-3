From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: document auto-login
Date: Thu, 14 Mar 2019 01:56:45 +0000
Message-ID: <57561.rc265395897@nixpkgs.nixlore.dev>
In-Reply-To: <57561.patch.bd9b82dece4f@nixpkgs.nixlore.dev>
References: <57561@nixpkgs.nixlore.dev> <57561.patch.bd9b82dece4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57561#discussion_r265395897
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -59,6 +59,32 @@
> [...]
> +  This is especially helpful if you have disk encryption enabled. Since you
> +  already have to provide a password to decrypt your disk, entering a second
> +  password to login can be redundant.
> +  </para>
> +  <para>
> +  To enable auto-login, you need to define your default window manager and
> +  desktop environment. If you wanted no desktop environment and i3 as your your
> +  windowzmanager, you'd define:

windowmanager
