From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 11 Feb 2019 11:22:16 +0000
Message-ID: <30459.c462294300@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-462294300
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I just discovered that systemd.network does support now wireguard as well:

https://manpages.debian.org/testing/systemd/systemd.netdev.5.en.html#%5BWIREGUARDPEER%5D_SECTION_OPTIONS

Maybe it's easier to just setup there? According to the nixos options it's not yet supported though.
