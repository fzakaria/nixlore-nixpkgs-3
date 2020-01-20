From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Mon, 20 Jan 2020 00:30:11 +0000
Message-ID: <77853.c576065343@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-576065343
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @anderslundstedt I think the issue is that playback with pulseaudio doesn't work otherwise, are you using the alsa backend?

Yes.

> security wise it wouldn't be any different than running any other piece of software as your user.

Which then is less secure than running that software under a separate user, right? I do not know whether it would be worth it to add options to the module for running under a separate user, for those who do not need pulseaudio playback. If not, then I will just use a private service so no problem.
