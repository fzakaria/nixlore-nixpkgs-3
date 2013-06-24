From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 12:23:12 +0000
Message-ID: <672.c19903504@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19903504
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noted this in 5a3f9c08b0e1e004606fe331bf34ad112c710bcd already, but maybe we should add a message attribute to `requireFile` so everyone is clear on the reasons behind this.

And I'm not a lawyer as well, which is why I used `requireFile` as i wasn't sure whether it is redistributable.
