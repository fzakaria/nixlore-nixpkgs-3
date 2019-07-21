From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 22:53:38 +0000
Message-ID: <47764.rc305639771@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620426@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305639771
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -125,10 +125,12 @@
> [...]
>    </para>
> +  <note>
>    <para>
> -   Note: for recent AMD GPUs you most likely want to keep either the defaults
> +   For recent AMD GPUs you most likely want to keep either the defaults
>     or <literal>"amdgpu"</literal> (both free).
>    </para>
> +  </note>

I actually did this on purpose: <note> is used inconsistently in this section of the manual. Is it ok to include it in this change?
