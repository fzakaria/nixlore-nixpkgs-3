From: "drvirgilio" <drvirgilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: add pygame dependency for midi support
Date: Fri, 23 Jan 2015 05:53:00 +0000
Message-ID: <5909.c71150852@nixpkgs.nixlore.dev>
In-Reply-To: <5909@nixpkgs.nixlore.dev>
References: <5909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5909#issuecomment-71150852
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From $src/INSTALL:

> For MIDI the PortMidi library is used, either via importing 'pypm',
> 'pyportmidi._pyportmidi, or, if that is not available, loading the pygame.pypm
> module from pygame; or, as a last resort, embedding the PortMidi C-library via
> ctypes. MIDI is optional.
> Optional:
>     PortMidi:
>         http://portmedia.sourceforge.net/portmidi/

So I'm not sure what the right thing to do is. This worked for me.
