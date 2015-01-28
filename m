From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Wed, 28 Jan 2015 22:59:48 +0000
Message-ID: <6015.c71935070@nixpkgs.nixlore.dev>
In-Reply-To: <6015@nixpkgs.nixlore.dev>
References: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015#issuecomment-71935070
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I'm not sure how to explain that phenomenon. The `use-binary-caches false` flag should guarantee that your system is consistent. As far as I can tell, it should be impossible for that error to occur when you've build the Haskell compiler and all packages locally.

I'll have to think about this.
