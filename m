From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong pulseaudio started by KDE
Date: Mon, 27 Oct 2014 10:38:44 +0000
Message-ID: <4663.c60574347@nixpkgs.nixlore.dev>
In-Reply-To: <4663@nixpkgs.nixlore.dev>
References: <4663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4663#issuecomment-60574347
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to understand who starts pulseaudio, however: it's non-systemwide by default, then it should be started by the xdg autostart. However the xdg autostart contains start-pulseaudio-x11 or start-pulseaudio-kde, but those binaries do not exist.
