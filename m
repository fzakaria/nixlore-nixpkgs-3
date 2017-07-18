From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Tue, 18 Jul 2017 09:58:27 +0000
Message-ID: <27312.c316016668@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-316016668
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved my development from a nixpkgs fork to a [private overlay repository](https://github.com/studio/studio/tree/master/nixpkgs) now. This makes my life easier because I only need to worry about my own use cases. I would prefer to be cooperating with the upstream repo but the workflows that I have found so far have not been that comfortable.

I feel like nixpkgs is mostly setup for people working on the master branch and also somewhat optimized for people who have commit access. I'm a downstream person who wants to stay at a safe distance from the bleeding edge and to avoid doing too much porting/rebasing busy-work.
