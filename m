From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hidden state with vim_configurable package
Date: Mon, 17 Dec 2012 22:30:38 +0000
Message-ID: <220.c11464856@nixpkgs.nixlore.dev>
In-Reply-To: <220@nixpkgs.nixlore.dev>
References: <220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220#issuecomment-11464856
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will document here as I did on irc that I could not get my test of :python print "hi", or a pandoc extension that called on python, to work before either adding "python" to the flags in all-packages or setting vim.python=true; in .nixpkgs/config.nix. on nixos 1.1pre2714... or on my ubuntu nix 1.1 install.
