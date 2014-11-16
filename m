From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.8 build fails on OSX Yosemite
Date: Sun, 16 Nov 2014 21:24:11 +0000
Message-ID: <4934.c63240128@nixpkgs.nixlore.dev>
In-Reply-To: <4934@nixpkgs.nixlore.dev>
References: <4934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4934#issuecomment-63240128
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this as well. Does it strike anyone else weird that it's trying to use the system gcc to build Python, rather than a Nix-bootstrapped gcc?

@aflatter, could you please add a bit more detail as to how to use @joelteon's master branch? I'm afraid I'm still too much of a Nix n00b to work it out myself. :-)
