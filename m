From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Tue, 15 Dec 2026 11:33:01 +0000
Message-ID: <560364.c7733436574@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#issuecomment-7733436574
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215113301.D2l75imWs3eVkPWbfwrlb_Zgb1gxmWnxIch5QyrQevk@z>

@Guelakais I was unaware of your work when I made this. This PR was meant to contribute something I was packaging locally back to the community, not to deliberately offend you.

1. The title format you are suggesting is not documented well in `pkgs/README.md`. I've found plenty of PRs matching both of our styles. For example: #582900. "Correct nomenclature" appears to be a matter of personal preference among some reasonable choices here. I chose my style based on line 211 of the README.

2. The work is not exactly duplicated. For one thing, I am not cloning the entire monorepo to get `mcap` built. My entire source is <40KiB, while yours is about 14MiB. Not huge, but a significant difference.

3. I appreciate that your acknowledgement of the work I put into this. Our overlap is only one package. We are both contributing useful things to the community. Let's direct our passions to making this useful for ourselves and our colleagues.

I'm happy to modify my code if you have concrete suggestions.
