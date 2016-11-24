From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rambox: build from sources
Date: Thu, 24 Nov 2016 11:40:53 +0000
Message-ID: <20657.c262756992@nixpkgs.nixlore.dev>
In-Reply-To: <20657@nixpkgs.nixlore.dev>
References: <20657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20657#issuecomment-262756992
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like electron, wants to download something from github after building.
This breaks the build in sandbox mode:

https://gist.github.com/Mic92/70a6da1f44a590fb4c2b86e61bd40237
