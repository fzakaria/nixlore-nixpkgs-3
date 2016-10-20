From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Thu, 20 Oct 2016 13:46:15 +0000
Message-ID: <19468.c255110164@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-255110164
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree. Disabling PaX for nix build users could open security holes under certain circumstances. And extremely few packages will need PaX exceptions to build, but not to run—PCRE may even be the only one.

I'm planning to make a patch for this once I find the time.
