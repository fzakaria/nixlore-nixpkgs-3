From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evince: enable all features
Date: Mon, 25 Mar 2019 16:08:44 +0000
Message-ID: <58259.c476266707@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259#issuecomment-476266707
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see too much of a problem with this aside from enabling the nautilus plugin by default.  (nautilus isn't present everywhere this is used)

Evince should work just fine even if you don't use nautilus.  The flag just builds an extension for nautilus, which shows additional file properties.

Are you concerned about the increase in closure size?  I don't really need the extension, but it is an easy addition which is hard to build otherwise.
