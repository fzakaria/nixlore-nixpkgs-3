From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 09:34:41 +0000
Message-ID: <6208.c73479979@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73479979
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 I don't think that's the point really. You could have a cost with setting up dns entries etc., yet you really want a single IP exposed.

Rather the point is: why would you need ipv6 for NAT where you can use ipv4 for internal IPs? Don't tell me you saturated all the 192.168.x.x and 10.x.x.x IPs :)
