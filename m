From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Tue, 05 Jul 2016 18:35:38 +0000
Message-ID: <16713.c230563981@nixpkgs.nixlore.dev>
In-Reply-To: <16713@nixpkgs.nixlore.dev>
References: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713#issuecomment-230563981
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At one point I saw pulseaudio network sources/sinks in pavucontrol, but now they don't appear anymore. "avahi-browse -at" shows the services all the time though (good). When the network sinks/sources were available in pavucontrol, I still couldn't use them (i.e. to output sound).

Had the same thing yesterday, after a reboot it was working again. It’s probably an upstream bug; maybe it’s only a transient error when switching between systems. Sadly, the pulseaudio activation model is dubious at best, who knows what can go wrong when switching the implementation.
