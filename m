From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Mon, 26 Aug 2019 09:11:14 +0000
Message-ID: <58526.c524785323@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-524785323
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been no response to my feedback above. I suggest not adding half-baked options since it causes user friction if they are removed later :)

Note also that the unit ordering issue has been fixed, so you shouldn't be experiencing delayed starts anyway unless you're still on 19.03, in which case you could employ any of various workarounds.
