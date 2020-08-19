From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete systemConfig kernel parameter?
Date: Wed, 19 Aug 2020 18:38:30 +0000
Message-ID: <60184.c676593596@nixpkgs.nixlore.dev>
In-Reply-To: <60184@nixpkgs.nixlore.dev>
References: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184#issuecomment-676593596
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're talking about a soon to be decade-old commit that removed that kernel command-line parameter.

I don't think backwards compatibility up to 2010 generations is expected, and it should be simply removed.

If anyone can show me their system with a genuine 2010-era NixOS generation, and updates through the different NixOS releases through the years, maybe it can sway me over somehow not making it a breaking change. Though as this stands, this looks to me like cruft that don't need to be "handled" at all; simply removing it should be safe.

At the very worst, a user that loses access to their 2010-era generations can rebuild from a 20.03 generation to get their menu items working.
