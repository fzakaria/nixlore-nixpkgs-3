From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/network-manager: updates
Date: Thu, 30 Jan 2020 15:16:43 +0000
Message-ID: <78838.rc373009909@nixpkgs.nixlore.dev>
In-Reply-To: <78838.patch.cbce59a9cc35@nixpkgs.nixlore.dev>
References: <78838@nixpkgs.nixlore.dev> <78838.patch.cbce59a9cc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78838#discussion_r373009909
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
> @@ -28,17 +28,22 @@
> [...]
>   </para>
> 
>   <note>
>    <para>
>     `networking.networkmanager` and `networking.wireless`
> -   (WPA Supplicant) cannot be enabled at the same time: you can still connect
> -   to the wireless networks using NetworkManager.
> +   (WPA Supplicant) can be used together if desired. To do this you need to instruct

Thanks! Looks good.
