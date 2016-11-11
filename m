From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable ipv6 for cache.nixos.org (cloudfront)
Date: Fri, 11 Nov 2016 13:47:23 +0000
Message-ID: <19811.c259960457@nixpkgs.nixlore.dev>
In-Reply-To: <19811@nixpkgs.nixlore.dev>
References: <19811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19811#issuecomment-259960457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One might even ask, why Amazon not just enable it by default, 
because it is just a CNAME:

```
cache.nixos.org.        1166    IN      CNAME   d3m36hgdyp4koz.cloudfront.net.
```
