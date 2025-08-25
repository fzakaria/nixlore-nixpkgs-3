From: "mhussaincov93" <mhussaincov93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Mon, 25 Aug 2025 17:53:10 +0000
Message-ID: <30760.c3221197521@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-3221197521
X-GitHub-Login: mhussaincov93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello,
if the gnome de is selected via the installer, you get accessibility.
if mate is selected in the installer, the accessibility is not enabled.
orca is not present.
so,
could we have orca added to the mate profile?
along with speech-dispatcher and espeak-ng?
if this will help here's my accessibility segment from my configuration.nix.
  services.gnome.at-spi2-core.enable = true;
services.speechd.enable = true;
services.orca.enable = true;
could anyone tell me if i'm missing any accessibility flaggs?
would it be possible to have a service enablement for espeakup?
so that it can run on boot?
like
services.espeakup.enable = true;
this is not valid.
currently.
thanks.
Majid
