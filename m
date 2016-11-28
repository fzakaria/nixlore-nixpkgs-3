From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: Reduce the start rate limit interval from 10 to 3 seconds
Date: Mon, 28 Nov 2016 03:26:53 +0000
Message-ID: <20222.c263175624@nixpkgs.nixlore.dev>
In-Reply-To: <20222@nixpkgs.nixlore.dev>
References: <20222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20222#issuecomment-263175624
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh What exactly is your problem here? Networking devices that are not yet available or just waiting for DHCP? In the latter case, dhcpcd would be the right place to change this. I don't think static configurations suffer from wait time at boot.
