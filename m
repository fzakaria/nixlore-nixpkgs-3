From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Tue, 02 Jun 2015 19:10:47 +0000
Message-ID: <6732.c108061411@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-108061411
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Granted it is all a little academic since any rogue process can download the private ssh keys right from the metadata server.

@oconnorr you can restrict access to the metadata service via `iptables` based on user. I've been meaning to package the functionality up for EC2's metadata service, and I'm sure we could carry over the same rule to GCE.
