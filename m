From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DHCPv6 improvements
Date: Sun, 15 Jan 2017 00:35:58 +0000
Message-ID: <21882.c272664532@nixpkgs.nixlore.dev>
In-Reply-To: <21882@nixpkgs.nixlore.dev>
References: <21882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21882#issuecomment-272664532
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Do you think it's okay to allow DHCPv6 client traffic in firewall unconditionally? I don't see any immediate security problems (it's also enabled in Red Hat by default it seems, not sure about others) but I'm a newcomer to IPv6...
