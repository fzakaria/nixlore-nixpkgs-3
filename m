From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 06:34:27 +0000
Message-ID: <84433.rc403857354@nixpkgs.nixlore.dev>
In-Reply-To: <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403857354
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
> [...]
> 
> +      enableFortiSSL = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable the FortiSSL plugin.
> +          </para><para>
> +          If you enable this option the <literal>networkmanager_fortisslvpn</literal>

```suggestion
          If you enable this option, the <literal>networkmanager_fortisslvpn</literal>
```
Same as last time: cascade this change please :)
