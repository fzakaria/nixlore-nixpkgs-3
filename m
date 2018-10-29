From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Mon, 29 Oct 2018 23:13:25 +0000
Message-ID: <47780.c434114853@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-434114853
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's build some important packages that directly depend on iptables:
@grahamcofborg build systemd networkmanager libvirt strongswan docker
