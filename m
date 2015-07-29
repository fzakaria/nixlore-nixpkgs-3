From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: confusion using JACK with PulseAudio
Date: Wed, 29 Jul 2015 06:33:04 +0000
Message-ID: <9036.c125856505@nixpkgs.nixlore.dev>
In-Reply-To: <9036@nixpkgs.nixlore.dev>
References: <9036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9036#issuecomment-125856505
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the mailing list discussion I started: http://lists.freedesktop.org/archives/pulseaudio-discuss/2015-July/024199.html

It's not an upstream bug. However there may be something nixpkgs can do to make this work out of the box. The thing that isn't working is switching all applications to using the PulseAudio JACK Sink when the JACK server is started, and I presume that must be configured somehow. That should probably be the default.
