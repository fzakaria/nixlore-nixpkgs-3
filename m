From: "dayflip" <dayflip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Tue, 25 Feb 2020 02:27:26 +0000
Message-ID: <80871.c590649607@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590649607
X-GitHub-Login: dayflip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I switching around display manager. I had one thing pop up. With lightdm and gdm. 
`A start job is running for /sys/subsystem/net/devices/wlp8s0 ( Xmin Xs / 1min 30s)`
But this does not pop up with sddm. Witch is odd.
I have not touch this part. Since configuration.nix was made. I mostly only used weird. But still keep wireless stuff for bluetooth.
>networking.useDHCP = false;
networking.interfaces.enp10s0.useDHCP = true;
networking.interfaces.wlp8s0.useDHCP = true;

And I have iwd enable. `networking.wireless.iwd.enable = true;`
