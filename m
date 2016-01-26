From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2 - make SDL2 pkg-config require x11, where appropriate
Date: Tue, 26 Jan 2016 02:10:17 +0000
Message-ID: <12586.c174776621@nixpkgs.nixlore.dev>
In-Reply-To: <12586@nixpkgs.nixlore.dev>
References: <12586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12586#issuecomment-174776621
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported to SDL2. Though I now wonder whether it is necessary since SDL itself doesn't /have/ to use X11, even on linux systems. We don't want to link to libX11 if the application is using directfb on linux. Might want this to be up to the library user as to whether to link to X11 libraries.
