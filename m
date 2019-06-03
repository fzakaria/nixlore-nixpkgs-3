From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.7.4 -> 8.8.0
Date: Mon, 03 Jun 2019 20:56:48 +0000
Message-ID: <62591.c498423724@nixpkgs.nixlore.dev>
In-Reply-To: <62591@nixpkgs.nixlore.dev>
References: <62591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62591#issuecomment-498423724
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `nip2`'s build for me, x86_64 non-nixos linux - I suspect it might need to be bumped at the same time - from what I can remember they're quite tightly bound packages.

Failure log: https://gist.github.com/risicle/c5d60d3a13c726390855a0b5ca90b6ba
