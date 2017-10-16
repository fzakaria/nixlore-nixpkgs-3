From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 16 Oct 2017 12:31:01 +0000
Message-ID: <30459.c336872169@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-336872169
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a Turris Omni router. In it I run dnsmasq to resolve the server domain name (dyndns address) locally. So that it resolves properly from the lan and from the wan.

The entry for dnsmasq in the /etc/hosts.add file in the TO router is:

`10.0.0.10 wireguard.server.tld`
