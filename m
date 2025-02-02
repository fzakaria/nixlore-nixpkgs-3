From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.pulseaudio.enable conflicts with sound.mediaKeys.enable
Date: Sun, 02 Feb 2025 09:36:30 +0000
Message-ID: <66854.c2629318111@nixpkgs.nixlore.dev>
In-Reply-To: <66854@nixpkgs.nixlore.dev>
References: <66854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66854#issuecomment-2629318111
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this ticket closed? The PR was declined and the problem still seems to exist.

For future googlers using pipewire (which has the same problem OOTB even using alsa emulation & alsa commands), the simplest way to work around this is probably `services.pipewire.systemWide = true;`
