From: "joehillen" <joehillen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS fails during nixos-install in Virtualbox
Date: Wed, 04 Mar 2015 15:56:11 +0000
Message-ID: <6066.c77184200@nixpkgs.nixlore.dev>
In-Reply-To: <6066@nixpkgs.nixlore.dev>
References: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066#issuecomment-77184200
X-GitHub-Login: joehillen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have to give up one this issue. The bisect has become hopeless. All I've been able to determine is that the issue was introduced when staging was merged into master, de99c9c. 

The branch base will not build because it's too old, and most of the commits on that branch fail to boot, so I can't determine where this bug was introduced.
