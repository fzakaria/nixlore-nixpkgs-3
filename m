From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define the broadcast address for statically configured interfaces
Date: Sun, 28 Jan 2018 12:39:47 +0000
Message-ID: <34026.c361059896@nixpkgs.nixlore.dev>
In-Reply-To: <34026@nixpkgs.nixlore.dev>
References: <34026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34026#issuecomment-361059896
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an easy way to determine that it's not responding correctly to ARP requests? I feel like the output of ifconfig/ip is simply incorrect. At least, I see normal responses to broadcast pings (when I enable those responses.)

It feels like a lot of things would be fundamentally broken if this is truly the behaviour.
