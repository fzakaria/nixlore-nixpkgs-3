From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen-bridge sets incorrect netmask when using non default values for bridge adress/netmask
Date: Thu, 13 Apr 2017 14:36:58 +0000
Message-ID: <24588.c293913948@nixpkgs.nixlore.dev>
In-Reply-To: <24588@nixpkgs.nixlore.dev>
References: <24588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24588#issuecomment-293913948
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flávio Martins Prado <notifications@github.com> writes:

> By the way, enabling and configuring ovswitch by default for this
> (xen) is a good idea?

I'm not sure about the default, but having an option certainly wouldn't
hurt.

Personally, I configure a bunch of bridges and a bunch of custom routing
rules, as if my VMs live on a "private internet" (pre-BGP private
internet :)).
