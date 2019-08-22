From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmind: fix mimeType, xscheme-handler -> x-scheme-handler
Date: Thu, 22 Aug 2019 20:14:45 +0000
Message-ID: <67288.c524060023@nixpkgs.nixlore.dev>
In-Reply-To: <67288@nixpkgs.nixlore.dev>
References: <67288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67288#issuecomment-524060023
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure. Being honestly I guess that I simply mistyped this while adding the desktop file to the derivation. AUR also uses `x-scheme-handler` (https://aur.archlinux.org/cgit/aur.git/tree/xmind.desktop?h=xmind) and the package didn't change there for about a year: https://aur.archlinux.org/cgit/aur.git/commit/?h=xmind
