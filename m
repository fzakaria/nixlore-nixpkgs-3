From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 10:51:54 +0000
Message-ID: <41884.c396548430@nixpkgs.nixlore.dev>
In-Reply-To: <41884@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#issuecomment-396548430
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no real opinion on the cni config parts, so I will leave that for someone else to comment on. I can imagine that it might be useful.

I am in favor of the rest of the changes. I think it is best to remove the options, as was done, to eliminate confusion from the earlier mismatches.

I also confirm that the tests build and the address changes fix them.

Please note that ofborg has some comments that need to be addressed: https://gist.github.com/GrahamcOfBorg/6a730ee2359ad80fa119bb69b71da1d3
