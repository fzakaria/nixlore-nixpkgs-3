From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Mon, 14 Sep 2015 20:21:00 +0000
Message-ID: <9683.c140194823@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140194823
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior is working fine for me even before your change. Dnsmasq uses
inotify to determine when to reload /etc/dnsmasq-resolv.conf after
resolvconf writes to it. My resolv.conf currently and also seems to only
contain `nameserver 127.0.0.1`

On Mon, Sep 14, 2015, 09:49 ts468 notifications@github.com wrote:

> @edolstra https://github.com/edolstra Just as I don't know how github
> works, do you automatically get all messages that are written in a PR that
> you are a participant of, or do I have to at you explicitly in a message?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140141813.
