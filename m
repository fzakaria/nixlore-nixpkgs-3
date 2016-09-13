From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] virtualbox: 5.0.26 -> 5.1.6
Date: Tue, 13 Sep 2016 06:33:17 +0000
Message-ID: <18540.c246588205@nixpkgs.nixlore.dev>
In-Reply-To: <18540@nixpkgs.nixlore.dev>
References: <18540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18540#issuecomment-246588205
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou: Hm, it might even make sense to enable it by default, because it falls back to using ALSA if PulseAudio is unavailable at runtime. If people want to get rid of PulseAudio they can still use `nixpkgs.config.pulseaudio = false` or even override `pulseaudio` with `null`.
