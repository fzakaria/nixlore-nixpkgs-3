From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Tue, 22 May 2018 21:35:22 +0000
Message-ID: <39871.c391148621@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-391148621
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GDM (@halfline) is open to merging our XDG_DATA_DIRS patch, not sure about others.

Ah, that's good. 

> Pulseaudio should be socket activated, dbus session is launched by gnome-session, I think.

Right, that sounds reasonable. I'm guessing the same goes for all the desktop environments. Stand alone window managers would probably need some custom code, but that should be doable.

> I still think the following procedure (i.e. skipping the waylandSession) is the way to go:

It's absolutely a lot cleaner that's for sure so if we could make it work it's preferable. Seems like good plan.
