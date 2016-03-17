From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Thu, 17 Mar 2016 17:48:07 +0000
Message-ID: <13944.c197997585@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-197997585
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see, I've tried adding those targets and they don't do the right thing. The implication of that article is that you must use `network.target` with a `wait-online.service`, but it also implies that just `network-online.target` should be sufficient.... and it's not.
