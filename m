From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager VPN support isn't working
Date: Tue, 19 May 2015 23:59:57 +0000
Message-ID: <7908.c103700712@nixpkgs.nixlore.dev>
In-Reply-To: <7908@nixpkgs.nixlore.dev>
References: <7908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7908#issuecomment-103700712
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried NM with xfce already, but I don't remember if I tried the VPN
plugins. I will try tomorrow if I can.

On Wed, May 20, 2015 at 1:49 AM, Richard Wallace notifications@github.com
wrote:

> My networking config is
> 
>   environment.systemPackages = with pkgs; [
>     gnome3.networkmanagerapplet
>     gnome3.networkmanager_openconnect
>     gnome3.networkmanager_openvpn
>   ];
> 
>   networking = {
>     hostName = "tealc"; # Define your hostname.
>     extraHosts = ''
>       192.168.0.10 ronin
>       192.168.0.4 tealc
>       68.3.236.160 habitat
>     '';
>     networkmanager.enable = true;
>   };
> 
> It was working fine before the update. Maybe try using networkmanager on a
> system without GNOME?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7908#issuecomment-103699390.

## 

NixOS Linux http://nixos.org
