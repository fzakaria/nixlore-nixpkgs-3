From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Sun, 25 Feb 2018 18:29:27 +0000
Message-ID: <35127.c368332205@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368332205
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are on the subject of openvswitch, do you know of limitations regarding usage of `systemd-networkd` with `networking.vswitches` (I know it is forbidden by nixos, but I don't know why) ?

(I am planning on supporting both `networking.useNetworkd` and `networking.vswitches` at the same time because I need it for my setup)
