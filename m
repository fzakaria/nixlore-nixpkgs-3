From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp kernel updates
Date: Tue, 25 Jun 2019 10:00:06 +0000
Message-ID: <63713.c505375868@nixpkgs.nixlore.dev>
In-Reply-To: <63713@nixpkgs.nixlore.dev>
References: <63713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63713#issuecomment-505375868
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> curling ttp://amiusingmptcp.de might not be reliable enough as proxies/middleboxes can block MPTCP. That's maybe what happens in your case ? You could check your network with tracebox (a UCL software).

It already dropped all mptcp headers when reaching eth0. It is most probably linked to qemu netdev emulation. I know for sure that virtio does not work (obviously) but the commands have changed since my last test years ago.
