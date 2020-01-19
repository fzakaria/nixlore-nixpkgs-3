From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Sun, 19 Jan 2020 23:04:55 +0000
Message-ID: <77853.c576057757@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-576057757
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderslundstedt I think the issue is that playback with pulseaudio doesn't work otherwise, are you using the alsa backend? security wise it wouldn't be any different than running any other piece of software as your user.
