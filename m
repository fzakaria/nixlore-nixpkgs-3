From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Mon, 09 Oct 2017 17:34:36 +0000
Message-ID: <27050.c335227528@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-335227528
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace reveals that `kcm_pulseaudio` is being successfully opened. False alarm, I guess.

No file with "phonon4qt5_backend" in its fully qualified path is ever successfully found, though. Lots of failed searching.

Here's what "Audio and Video" looks like. Is the pane supposed to be blank? https://i.imgur.com/bclcs61.png
