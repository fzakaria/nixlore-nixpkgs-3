From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Sat, 26 Jul 2014 19:51:45 +0000
Message-ID: <3382.c50246638@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-50246638
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just make cacert package default for curl and git? User can still
override this, i don't see a problem with this.
On Jul 26, 2014 9:48 PM, "lethalman" notifications@github.com wrote:

> Is it viable to make cacert a dependency of curl?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-50246539.
