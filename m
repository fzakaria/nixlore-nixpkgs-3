From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The switch-to-configuration.pl logic is hard to follow and not really documented
Date: Sun, 17 Apr 2022 10:53:54 +0000
Message-ID: <24409.c1100852231@nixpkgs.nixlore.dev>
In-Reply-To: <24409@nixpkgs.nixlore.dev>
References: <24409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24409#issuecomment-1100852231
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should link from the top of `switch-to-configuration.pl` to the docs, and explain behaviour is documented there - maybe just a "look in the NixOS manual, section …", and then this issue can be closed.

The main idea is that people looking at the perl script know where to find the behaviour documentation.
