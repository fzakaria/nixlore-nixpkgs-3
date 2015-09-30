From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 17:38:34 +0000
Message-ID: <10155.c144486357@nixpkgs.nixlore.dev>
In-Reply-To: <10155@nixpkgs.nixlore.dev>
References: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155#issuecomment-144486357
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't change the default, it just allows you to override it. I agree that it can be dangerous to change, which is why I asked about adding a note - I'm not sure where to document that.

I personally use CAs instead of raw pubkeys, so I prefer to set this to the empty list. I'm new to NixOS and I wasn't able to change the setting from my configuration.nix - let me know if I'm missing something.
