From: "cgadski" <cgadski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added renoise
Date: Fri, 26 Jun 2015 15:44:34 +0000
Message-ID: <8402.c115736505@nixpkgs.nixlore.dev>
In-Reply-To: <8402@nixpkgs.nixlore.dev>
References: <8402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8402#issuecomment-115736505
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like separating the logical parts of a build so that it's easier to understand (for me at least) and you can sometimes change parts without having to rebuild everything. (Also I had a 'makeComfortable' function defined separately in my custom setup, so I just merged it into a single derivation when I made a pull request.)
