From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Mon, 14 Sep 2015 21:18:46 +0000
Message-ID: <9683.c140208749@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140208749
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Thanks, I didn't know that dnsmasq uses inotify. But I've also got `domain ...` and `search ...` entries in `/etc/resolv.conf` that `resolvconf` is including for my VPN connections. What would be the disadvantage of setting `libc=NO`?
