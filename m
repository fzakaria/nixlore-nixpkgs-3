From: "Akii" <Akii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Thu, 02 Aug 2018 12:55:27 +0000
Message-ID: <25485.c409916181@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-409916181
X-GitHub-Login: Akii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've to correct what I said. @yorickvP your statement seems to be correct. What happens in my case is that Cloudflare is actually handling the caching of the ETag correctly, not nginx.

So this approach is completely useless without external caching. I'll investigate further and see if I can come up with a solution.
