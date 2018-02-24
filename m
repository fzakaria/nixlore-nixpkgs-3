From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Sat, 24 Feb 2018 11:04:15 +0000
Message-ID: <35292.c368220389@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-368220389
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, PulseAudio is strictly less intrusive than systemd.

Except most people run PulseAudio directly connected to the network, for systemd this is not the case^W^W^W^W joking, of course it is (see their timesync, dns and http logging), but those, I think, still are separate parts you can disable. That's out of scope of this discussion, though.
