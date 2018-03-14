From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Wed, 14 Mar 2018 07:20:42 +0000
Message-ID: <35127.rc174369588@nixpkgs.nixlore.dev>
In-Reply-To: <35127.rc174242626@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev> <35127.rc174242626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#discussion_r174369588
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -487,9 +513,8 @@ in
>  
>            interfaces = mkOption {
>              example = [ "eth0" "eth1" ];

Good catch! I forgot to update the example. All done now !
