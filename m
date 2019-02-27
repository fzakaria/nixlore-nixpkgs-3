From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: avoid xorg build dependency
Date: Wed, 27 Feb 2019 09:20:24 +0000
Message-ID: <56066.c467786525@nixpkgs.nixlore.dev>
In-Reply-To: <56066@nixpkgs.nixlore.dev>
References: <56066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56066#issuecomment-467786525
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seems to pull something like three macros from x11, which could be inlined
instead of depending on the headers: https://github.com/freedesktop/lndir/blob/master/lndir.c#L75
