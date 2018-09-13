From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using overlays to change nixos module behaviour
Date: Thu, 13 Sep 2018 15:31:43 +0000
Message-ID: <46464.c421049654@nixpkgs.nixlore.dev>
In-Reply-To: <46464@nixpkgs.nixlore.dev>
References: <46464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46464#issuecomment-421049654
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thank you, I didn't know about this option !

I guess I can also use `mkOverride` and other related constructs to alter config properties in my config, but doing this, I need to rebuild the code in the `let` section of the module myself...

By the way, is there an `mkSomething` construct to undefine a value (say it is set by the module and I want it unset) ?
