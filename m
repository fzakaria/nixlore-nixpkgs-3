From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Thu, 05 Jul 2018 09:57:21 +0000
Message-ID: <43047.c402670938@nixpkgs.nixlore.dev>
In-Reply-To: <43047@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#issuecomment-402670938
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'd prefer to keep the cmake based build because it appears to be in better shape (no /usr/local, no bundled qscintila) and it is described in the building instructions.

I've always learnt that `qmake` is more suited for QT-based builds than `cmake`, but you're right in this case it seems to be better to ues `cmake` (and I'm not really interested in fixing the `qmake` instructions upstream :smile: )

>  I'd still appreciate you becoming the maintainer of this package.

Of course, feel free to add me to the maintainers list! :)
It took me a little while to fully understand the builds of thi spackage so I guess in case of further breakage I could help out %)
