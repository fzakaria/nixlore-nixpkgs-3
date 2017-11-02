From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Thu, 02 Nov 2017 04:52:26 +0000
Message-ID: <29250.c341317295@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-341317295
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK ALSA does software mixing by default (when necessary) and in our configuration.

Are you sure about that? As I recall we need to set up a dmix device for that to happen and I cannot find any config that does that.

The other points you make are very valid - assuming we want sound to just work, pulseaudio really is our only option at this point in time.
