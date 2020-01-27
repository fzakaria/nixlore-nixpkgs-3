From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Mon, 27 Jan 2020 01:25:10 +0000
Message-ID: <78583.rc371043870@nixpkgs.nixlore.dev>
In-Reply-To: <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371043870
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -85,11 +85,14 @@
>  <programlisting>
>  <xref linkend="opt-services.xserver.displayManager.defaultSession"/> = "none+i3";
>  </programlisting>
> -  And, finally, to enable auto-login for a user <literal>johndoe</literal>:
> +  Every display-manager in NixOS supports auto-login, here's an example

nit

```suggestion
  Every display manager in NixOS supports auto-login, here is an example
```
