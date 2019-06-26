From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Wed, 26 Jun 2019 21:53:30 +0000
Message-ID: <62635.c506059325@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-506059325
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, if Azure uses grow partition, and if I recall my own work from 2 weeks ago, it does... then we should also push for this to be merged: https://github.com/NixOS/nixpkgs/pull/58471

BTW: This branch isn't in a good state to be merged. I think I did a bunch of fixes on a VM and then blew away the machine without pushing the changes up. I'll have to to do it again and there are a few other things on the list first.
