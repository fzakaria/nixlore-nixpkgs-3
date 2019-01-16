From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix no longer loads channel or cache
Date: Wed, 16 Jan 2019 19:15:16 +0000
Message-ID: <41312.c454903607@nixpkgs.nixlore.dev>
In-Reply-To: <41312@nixpkgs.nixlore.dev>
References: <41312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41312#issuecomment-454903607
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I think I just figured out the darwin fork bug because of your comment https://github.com/NixOS/nix/issues/2523#issuecomment-454902104

I'm not sure, but if this also works around the problems for linux we could do this by default instead of using an old version.
