From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Thu, 08 Jan 2015 00:42:21 +0000
Message-ID: <5632.c69118801@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-69118801
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not provide a well-documented `pulseaudio.flatVolumes` _that defaults to upstream's_ `true`? There are good reasons for that, too.

The "damage" agument is, well, at least it's original.
