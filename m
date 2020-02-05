From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXft: add color emoji rendering support
Date: Wed, 05 Feb 2020 02:02:28 +0000
Message-ID: <79176.c582206139@nixpkgs.nixlore.dev>
In-Reply-To: <79176@nixpkgs.nixlore.dev>
References: <79176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79176#issuecomment-582206139
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, someone on the upstream issue mentioned that this change breaks some fallback behavior re:glyphs not in base font (CJK, often): https://gitlab.freedesktop.org/xorg/lib/libxft/merge_requests/1#note_402043 .

I haven't tested this, just wanted to make sure this wasn't missed (if indeed an issue for us).

Otherwise, looking forward to emoji color goodness in libXft soon! :)
