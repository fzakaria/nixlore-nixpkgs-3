From: "mhussaincov" <mhussaincov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Thu, 16 Apr 2020 15:02:17 +0000
Message-ID: <30760.c614708644@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-614708644
X-GitHub-Login: mhussaincov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi there,
not sure if this is still open?
but heres to what is required to get things in regard to accessibility going,
if the iso has a live session that is boots in to a desktop, then having the folowing packages installed would assist greatly.
orca, the screen reader
speech-dispatcher required 
espeak
required for the next piece of software
espeakup
enables speech on the consol
e.g tty1.
note, you would have to enable espeakup.service via systemd.
another note, i'm blind myself.
there is espeak-ng but it is not compatable with espeakup for some reason,
pulseaudio also required.
the best desktop for accessibility is the mate-desktop currently,
maybe spinning an iso with these changes to see if it would function?
what is the installer gtk, qt?
I hope this is enough information?
how does the text based installer work?
is it a menu driven installer?
e.g 
choose desktop enviroment,
1, mate, 2, gnome, 3, lxqt etc?
I hope this is of help?
Majid
