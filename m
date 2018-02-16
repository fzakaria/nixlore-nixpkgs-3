From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 15:42:51 +0000
Message-ID: <35005.c366271026@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366271026
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "But users that don't want it can still run firefox with pure ALSA!"
>With choppy WebRTC sound? And if they don't like choppy WebRTC sound? They then will be forced to use pulseaudio on the whole system. This is not a solution.

It's not a great solution, but it *is a* solution. It's a solution that's satisfactory by my standards and I'm too lazy to report a bug upstream (register an account on the bugtracker, gather all the appropriate information, etc) when this is upstream's first suggestion and it does solve my problem. Sorry!

This also does *not* force use of pulseaudio on anybody. libpulseaudio was already in the closure, and firefox will *still* use ALSA if pulseaudio is not enabled (tested this just now).
