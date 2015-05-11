From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The link to CLTools 404s
Date: Mon, 11 May 2015 11:50:50 +0000
Message-ID: <7620.c100884382@nixpkgs.nixlore.dev>
In-Reply-To: <7620@nixpkgs.nixlore.dev>
References: <7620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7620#issuecomment-100884382
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a problem with their CDN, NOT working for me from this host:

despina ~ % host swcdn.apple.com
swcdn.apple.com is an alias for swcdn.apple.com.akadns.net.
swcdn.apple.com.akadns.net is an alias for swcdn.apple.com.edgesuite.net.
swcdn.apple.com.edgesuite.net is an alias for a1271.gi3.akamai.net.
a1271.gi3.akamai.net has address 196.26.223.17
a1271.gi3.akamai.net has address 196.26.223.11

But IS working from a host in a different geo location:

umbriel ~ % host swcdn.apple.com
swcdn.apple.com is an alias for swcdn.apple.com.akadns.net.
swcdn.apple.com.akadns.net is an alias for swcdn.g.aaplimg.com.
swcdn.g.aaplimg.com has address 17.253.8.223
