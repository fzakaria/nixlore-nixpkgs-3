From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Sat, 05 Apr 2014 18:35:20 +0000
Message-ID: <1773.c39646873@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-39646873
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have `services.dataDir`, which is just a simple string(defaulting
to /var), that modules can use, defined in my fork, and i use it in my user
services implementation.  I will make pull request for `services.dataDir`
if you think it's ok?
On Apr 5, 2014 7:38 PM, "Shea Levy" notifications@github.com wrote:

> I think this will be more useful once we have user services, but no real
> objections from me (other than the general objection that we shouldn't
> provide configurability that doesn't provide useful benefits)
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1773#issuecomment-39645244
> .
