From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: tunnel configuration fixes
Date: Thu, 30 Nov 2017 01:53:08 +0000
Message-ID: <32186.c348057463@nixpkgs.nixlore.dev>
In-Reply-To: <32186@nixpkgs.nixlore.dev>
References: <32186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32186#issuecomment-348057463
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The inTunnels configuration is always empty because it's impossible to satisfy the condition - you cannot declare a host attribute as the validation fails.

Noob question: is it possible/is there an example somewhere on how to setup an overlay for a service.
