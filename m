From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:08:42 +0000
Message-ID: <75389.rc355735245@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355735245
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -39,7 +39,7 @@
>    can select an alternative one by picking one of the following lines:
>  <programlisting>
>  <xref linkend="opt-services.xserver.displayManager.sddm.enable"/> = true;
> -<xref linkend="opt-services.xserver.displayManager.gdm.enable"/> = true;
> +<xref linkend="opt-services.xserver.displayManager.slim.enable"/> = true;

```suggestion
<xref linkend="opt-services.xserver.displayManager.gdm.enable"/> = true;
<xref linkend="opt-services.xserver.displayManager.slim.enable"/> = true; # limited integration
```
