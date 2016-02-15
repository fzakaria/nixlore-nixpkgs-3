From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Mon, 15 Feb 2016 22:38:00 +0000
Message-ID: <12949.c184426121@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-184426121
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't really know Perl so I have no knowledge of its idioms but it seems to me it's an example of script where this can be useful. It will be run-time of course, `-Werror` was for an analogy ~_^. But if we replace new `grub.cfg` atomically (and I think we do) then panicking mid-way would do the necessary job (worst case we would have `grub.cfg.tmp` left somewhere).
