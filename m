From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio realtime error with jackdbus integration
Date: Wed, 08 Jun 2016 14:05:19 +0000
Message-ID: <15851.c224599449@nixpkgs.nixlore.dev>
In-Reply-To: <15851@nixpkgs.nixlore.dev>
References: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851#issuecomment-224599449
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that doesn't have any effect. notice that the original problem I'm reporting isn't with my systemd unit. The problem I'm reporting is that running jack_control manually from a shell causes an error from pulseaudio - that has nothing to do with `wantedBy` or `after` - and I do this when it's quite clear that pulseaudio is up.

Are you able to reproduce the same problem?
