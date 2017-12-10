From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document the firewall port ranges options
Date: Sun, 10 Dec 2017 16:41:12 +0000
Message-ID: <32540.rc155953138@nixpkgs.nixlore.dev>
In-Reply-To: <32540.patch.63af1f78075a@nixpkgs.nixlore.dev>
References: <32540@nixpkgs.nixlore.dev> <32540.patch.63af1f78075a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32540#discussion_r155953138
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/firewall.xml b/nixos/doc/manual/configuration/firewall.xml
> @@ -25,8 +25,21 @@ networking.firewall.allowedTCPPorts = [ 80 443 ];
>  Note that TCP port 22 (ssh) is opened automatically if the SSH daemon
>  is enabled (<option>services.openssh.enable = true</option>).  UDP
>  ports can be opened through
> -<option>networking.firewall.allowedUDPPorts</option>.  Also of
> -interest is
> +<option>networking.firewall.allowedUDPPorts</option>.
> +
> +You can open ranges of TCP ports with:

Try not to use "You"
