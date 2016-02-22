From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Mon, 22 Feb 2016 08:21:52 +0000
Message-ID: <9644.c187065260@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-187065260
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching this over the internet now yields some similar issues and one bug in the KDE bug tracker https://bugs.kde.org/show_bug.cgi?id=350798.

Apparently disconnected network printers may cause issues.
Do you still experience the slowness when network is disabled or these printers removed ?
If not, the only hint in the above bug is that our build may be wrong... Not very helpful.

Anyway, could you attach examples of such slow files ?
