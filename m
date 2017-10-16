From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 16 Oct 2017 12:34:36 +0000
Message-ID: <30459.c336872997@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-336872997
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardware used isn't relevant.

What is in your `/etc/resolv.conf`? `nameserver 127.0.0.1`? What's in your `/etc/nsswitch.conf`? Does this issue occur because wg is executed before dnsmasq is started? What is the purpose of you using `/etc/hosts.add` in that way, rather than ordinary DNS?
