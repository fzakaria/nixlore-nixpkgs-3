From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Sat, 21 Dec 2019 10:27:54 +0000
Message-ID: <75566.c568170269@nixpkgs.nixlore.dev>
In-Reply-To: <75566@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#issuecomment-568170269
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s a short breakdown:

`useRailsExpress`: unofficial patchset
`rubygemsSupport`: small scripts, no gems required
`zlibSupport`: zlib module (pretty specific)
`opensslSupport`: https/ssl; important for webclients, but imposes a runtime dependency openssl
`gdbmSupport`: age-old key-value database
`cursesSupport`: curses is pretty specific, usually not required for simple scripts
`fiddleSupport`: libffi runtime dependency
`yamlSupport`: libyaml runtime dependency
`docSupport`: not required for small scripts
