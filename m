From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Sun, 30 Dec 2018 15:38:54 +0000
Message-ID: <52411.c450568598@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450568598
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a question, but where does `enp0s25` come from? I see that the wireless interface is included at `networking.wireless.interfaces` but I'm lost on where `enp0s25` comes from. I only have a single network interface, `wlp59s0`.

Also it seems I can't use `iwd` with this currently, since I read that dbus services can't connect to network namespaces.

Oops, thought `enp0s25` was required, forgot that it was an interface for ethernet connections.
