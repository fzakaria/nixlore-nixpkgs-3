From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Sonata music player (MPD client)
Date: Sun, 31 Jan 2016 20:04:23 +0000
Message-ID: <12720.c177597922@nixpkgs.nixlore.dev>
In-Reply-To: <12720@nixpkgs.nixlore.dev>
References: <12720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12720#issuecomment-177597922
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fpletz, I don't see that message. I have tested under Gnome 3 and xmonad (within a gnome-session). Which desktop environment are you using? In the Sonata code, I can't find any references to dconf or gsettings, and the only reference to GIO is in a drag&drop callback.
