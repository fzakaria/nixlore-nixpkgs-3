From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: optionally enable pulseaudio
Date: Sun, 31 May 2015 17:56:27 +0000
Message-ID: <8087.c107227918@nixpkgs.nixlore.dev>
In-Reply-To: <8087@nixpkgs.nixlore.dev>
References: <8087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8087#issuecomment-107227918
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d say that currently PulseAudio in Firefox seems to be horribly broken, at least for me. I have been using Firefox built with PulseAudio support for a few weeks now and I have no damn idea why, but occasionally it stops using PulseAudio for audio output and falls back to ALSA (which in my case means no audio at all, since I’m not on NixOS and the ALSA plugin doesn’t work in this configuration, see #7867). So I resort to watching YouTube videos in Chrome.

Do you have any ideas on this? Personally I don’t feel like investigating this stuff any time soon.

P.S. `config` is deprecated, PRs that add `config` options are typically booed.
