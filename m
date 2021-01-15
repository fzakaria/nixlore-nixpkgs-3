From: "lietu" <lietu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Fri, 15 Jan 2021 13:39:26 +0000
Message-ID: <10723.c760947336@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-760947336
X-GitHub-Login: lietu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You really should reconsider this. Principle of least astonishment applies. I tried multiple times to enable the clearly obvious spelling of `virtualization.vmware.guest.enable = true;`

The entire tech industry has pretty much decided that American English is the one everyone uses. And then you're not even consistent about this? This is *really* an awful anti-feature for Nix right now and pretty much makes it unusable for me.

I can't just waste time all the time banging my head against the wall trying to guess spelling for things because you can't be consistent.
