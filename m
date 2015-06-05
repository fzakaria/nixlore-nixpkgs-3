From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Fri, 05 Jun 2015 07:04:23 +0000
Message-ID: <6732.c109183050@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-109183050
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin that's a great idea!

On Tue, Jun 2, 2015, 9:10 PM Daniel Peebles notifications@github.com
wrote:

> Granted it is all a little academic since any rogue process can download
> the private ssh keys right from the metadata server.
> 
> @oconnorr https://github.com/oconnorr you can restrict access to the
> metadata service via iptables based on user. I've been meaning to package
> the functionality up for EC2's metadata service, and I'm sure we could
> carry over the same rule to GCE.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-108061411.
