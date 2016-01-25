From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2 - make SDL2 pkg-config require x11, where appropriate
Date: Mon, 25 Jan 2016 22:39:26 +0000
Message-ID: <12586.c174704558@nixpkgs.nixlore.dev>
In-Reply-To: <12586@nixpkgs.nixlore.dev>
References: <12586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12586#issuecomment-174704558
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat My original thought is that x11.pc is a nixos only idiom since since X11 headers aren't in a standard location. Looking at debians libx11-dev and fedora libx11-devel, my assumption was wrong. I'll report upstream, thank you.
