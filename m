From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Thu, 26 Mar 2020 06:40:24 +0000
Message-ID: <78827.c604257787@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#issuecomment-604257787
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those subscribed, I've updated this significantly. To summarize, I'll just copy the new PR body text. It now includes:
* add a diskSize option
* enable boot.growPartition so that / is expanded when it boots in Azure
* add a pair of scripts that make it easy to see how to:
   1. build a custom image and upload it as a disk, then create a re-usable image from it
   2. boot a VM from the image

And the demo! https://asciinema.org/a/euXb9dIeUybE3VkstLWLbvhmp
