From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 09:46:50 +0000
Message-ID: <6208.c73481441@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73481441
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 I'm not sure to understand, you're suggesting each container have a public IPv6 address, and setup DNS entries to address each container? It's probably the best solution to embrace IPv6, but in a first place I wanted to avoid setting up DNS entries for each container, and rather centralize everything on the host IP.

@lethalman I could indeed stick to IPv4 for internal IPs, NAT64 would be a better solution but I didn't managed to get it working the last time I tried. I'll give it a go again by tomorrow. It would be handy to have a way to configure NAT64 from NixOS configuration anyway!
