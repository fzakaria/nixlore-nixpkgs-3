From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 02:44:05 +0000
Message-ID: <73795.c555810414@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-555810414
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `configVersion` need to be changed, and what does this mean for `fontconfig_210`? Do we need three nested sets of conf directories now, or only the two as we have presently?
(and how do we know/determine the answers to these questions?)

The above matters for having a good story for folks using paths built against current fontconfig, etc...
