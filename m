From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Wed, 08 Mar 2017 14:50:21 +0000
Message-ID: <14874.c285060984@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-285060984
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Occasional 404? You have *15* participants in this issue, of which more than 5 have seen the issue. 

If given all this evidence, you have no inclination to make it reliably work, then I (and many others) know enough. 

How many people do you think didn't report anything and simply worked around it by trying indefinitely automatically or just abandoned Nix the first time they saw this behaviour? 

How many people do you think are going to report issues in the future when clearly your first go-to response is "It doesn't exist"?  

I didn't say to drop S3/Cloudfront. I recommended you to let someone *else* manage this, because *you* clearly are not qualified (otherwise it would have worked after a few years of failure, right?). Regardless of whether or not it's a "free" service.  

The failure likely isn't with Amazon/Cloudfront; it's with you.

So, what are you going to do? Close this issue and ignore it exists?

I also recommend you to read what I say next time, since you clearly missed my last line. Exceptions are one method of aborting control flow, as you probably are aware of. 

Until this is fixed, the website is falsely advertising, which is illegal in certain countries:
```
Built on top of the Nix package manager, it is completely declarative, 
makes upgrading systems reliable, and has many other advantages.
```
It is *not* reliable. Far from it, in fact. 

@domenkozar That's a valid response. I had expected more from @edolstra.
