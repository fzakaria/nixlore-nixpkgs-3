From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler fails to start
Date: Fri, 28 Aug 2015 06:06:47 +0000
Message-ID: <9457.c135643442@nixpkgs.nixlore.dev>
In-Reply-To: <9457@nixpkgs.nixlore.dev>
References: <9457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9457#issuecomment-135643442
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gavinrogers installing tribler off of commit 225ae4c5f8a11183fffbc0f78c988f0a2cf3d16f works without crashing. Can you confirm? If it does then it should be as easy a `git bisect` with something like `timeout` to figure out which commit started breaking it.
