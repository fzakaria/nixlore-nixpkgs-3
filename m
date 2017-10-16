From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: init
Date: Mon, 16 Oct 2017 12:04:47 +0000
Message-ID: <30397.c336866448@nixpkgs.nixlore.dev>
In-Reply-To: <30397@nixpkgs.nixlore.dev>
References: <30397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30397#issuecomment-336866448
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra the reason I didn't propose this in core Nix is the lifecycle. If we determine there is something useless in this command, or more important information, it takes just a couple days to update it. I would prefer it be in core Nix, but I think it would be helpful to mature the tool for a bit. That said, I agree: making the nix tool better at describing itself is a good idea, and we could use that information to remove some of the sillier things this tool does to work.
