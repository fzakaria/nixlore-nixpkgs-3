From: "mk0x9" <mk0x9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd on darwin
Date: Mon, 27 Jul 2015 19:13:03 +0000
Message-ID: <8891.c125310579@nixpkgs.nixlore.dev>
In-Reply-To: <8891@nixpkgs.nixlore.dev>
References: <8891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8891#issuecomment-125310579
X-GitHub-Login: mk0x9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this doesn't break darwin experience, because mpd contains mature OS X sound system support.

Anyway, problems isn't in pulseaudio and jack, there is something wonky with boost and c++ exceptions. If only someone with darwin and c++ knowledge could look into it.
