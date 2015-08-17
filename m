From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.nsd.zones.<name>.data: Do not interpret '$' sign.
Date: Mon, 17 Aug 2015 11:00:35 +0000
Message-ID: <9284.c131781596@nixpkgs.nixlore.dev>
In-Reply-To: <9284@nixpkgs.nixlore.dev>
References: <9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9284#issuecomment-131781596
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: This really is how it should have been from the start on.

I have tested it and I am already using it in production without any flaws.
This patch however will break all `nsd` configurations out there—should we add some kind of notification/warning when building the new configuration?
