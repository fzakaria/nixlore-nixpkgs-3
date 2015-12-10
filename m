From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: add service
Date: Thu, 10 Dec 2015 10:24:42 +0000
Message-ID: <11548.c163568756@nixpkgs.nixlore.dev>
In-Reply-To: <11548@nixpkgs.nixlore.dev>
References: <11548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11548#issuecomment-163568756
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich Looking at Gentoo again, it seems like it's touching iptables so probably needs root access. Their init script also runs a `/etc/miniupnpd/iptables_removeall.sh` script on stop which might apply for us as well ? See https://gitweb.gentoo.org/repo/gentoo.git/tree/net-misc/miniupnpd/files/miniupnpd-init.d
