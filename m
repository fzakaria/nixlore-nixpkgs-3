From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Wed, 30 Oct 2019 03:12:37 +0000
Message-ID: <69342.c547720754@nixpkgs.nixlore.dev>
In-Reply-To: <69342@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#issuecomment-547720754
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for your contributions on this.

In a future PR it would be nice to see this module take advantage of the `services.mysql.ensureUsers` option to provide a seamless experience for the user. I would also love to see usage of `PermissionsStartOnly` removed from this module as that feature has been deprecated.
