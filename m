From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tailscale: init at 0.94-236.
Date: Mon, 10 Feb 2020 23:47:54 +0000
Message-ID: <78008.c584414841@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008#issuecomment-584414841
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, you're quick on the mark :)

Yes, it makes complete sense to drop this in favor of an OSS derivation.

In fact, it makes even _more_ sense for me to wait on a nix pkg until we're replaced relaynode (old, prototype code that we currently ship for linux) with tailscaled (shiny, new, more featured code that we don't ship yet). I'll close this and make a new PR when tailscaled is ready to ship :)
