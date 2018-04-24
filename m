From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clementine is badly broken
Date: Tue, 24 Apr 2018 20:44:52 +0000
Message-ID: <39409.c384073903@nixpkgs.nixlore.dev>
In-Reply-To: <39409@nixpkgs.nixlore.dev>
References: <39409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39409#issuecomment-384073903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the GStreamer playback of FLAC and MP3 files in GNOME Music and Quod Libet and it worked fine. Actually, Rhythmbox did not build with GStreamer 1.14, I fixed it in bfd213aa2d1 and verified it plays as well.

Regarding Clementine, the upstream issue seems to be reported against GStreamer 1.10 so the recent GStreamer update is probably not be relevant.
