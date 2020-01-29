From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling ipv6 globally does not apply to all adapters
Date: Wed, 29 Jan 2020 15:02:25 +0000
Message-ID: <72451.c579795879@nixpkgs.nixlore.dev>
In-Reply-To: <72451@nixpkgs.nixlore.dev>
References: <72451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72451#issuecomment-579795879
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue. I had to apply a manual fix on a single interface using a normal sysctl.
`net.ipv6.conf.wlp2s0.disable_ipv6`
