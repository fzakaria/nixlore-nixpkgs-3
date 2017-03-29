From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Wed, 29 Mar 2017 07:30:16 +0000
Message-ID: <24433.c290007079@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-290007079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it's a bit off-topic, but I would be interested in how exactly the DNS breakage happens.  I wasn't really disappointed by a 15 € router breaking some DNS queries, but I see yours is much more expensive.  Would you try a few (k)dig commands for me, e.g. `dig @k.root-servers.net. . NS`? (If so, we should probably continue that over e-mail/XMPP/...)
