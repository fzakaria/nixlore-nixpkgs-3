From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Thu, 30 Jan 2020 20:49:15 +0000
Message-ID: <77853.c580453360@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-580453360
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @anderslundstedt I think the issue is that playback with pulseaudio doesn't work otherwise, are you using the alsa backend?
> 
> Yes.

I've tried again and I can't get either backends to work (using nixos-unstable, not this PR). Is there anything special you do to get the alsa backend to work?
