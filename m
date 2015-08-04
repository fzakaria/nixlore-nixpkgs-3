From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks internal libvirtd packets
Date: Tue, 04 Aug 2015 12:11:21 +0000
Message-ID: <9067.c127579809@nixpkgs.nixlore.dev>
In-Reply-To: <9067@nixpkgs.nixlore.dev>
References: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-127579809
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as #8967, it's not specific to libvirt's dnsmasq and radvd has the same problems.

I cant make it work by disabling the firewall.
