From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE and PulseAudio Not Working
Date: Wed, 17 Dec 2014 00:01:26 +0000
Message-ID: <5180.c67255886@nixpkgs.nixlore.dev>
In-Reply-To: <5180@nixpkgs.nixlore.dev>
References: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180#issuecomment-67255886
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't hear any sound in the KDE audio system configuration but `gst-inspect pulsesink` and `clementine` are working fine with recent `nixos-unstable` and `nixos-14.12`:

https://gist.github.com/geerds/d1a609a4867bff8991c3

(I don't know if KDEs audio system configuration ever worked)
