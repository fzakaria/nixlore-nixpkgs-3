From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 18:57:44 +0000
Message-ID: <35005.c366327025@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366327025
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio gets distorted: https://sphalerite.org/dump/firefox-webrtc-alsa.wav this is me saying "hello world" on a jitsi meet call, recorded externally through my laptop's headphone port.

Nothing relevant in any of the logs. Running firefox under apulse does indeed fix it.
