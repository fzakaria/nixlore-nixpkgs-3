From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sat, 18 Apr 2020 05:02:51 +0000
Message-ID: <82694.c615561990@nixpkgs.nixlore.dev>
In-Reply-To: <82694@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#issuecomment-615561990
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work @lionello, thanks.

Would you mind changing the bootstrap of ldc?
The bootstrap version 0.17.x shouldn't be used anymore but instead a solution as you did for bootstrapping dmd should be preferred.
I wanted to do it for a long time but now that you already achieved it with dmd it should be straight forward with ldc I guess.
