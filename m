From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok not working with phonon + gstreamer + pulseaudio + kde5
Date: Fri, 05 Jan 2018 03:50:55 +0000
Message-ID: <16588.c355466616@nixpkgs.nixlore.dev>
In-Reply-To: <16588@nixpkgs.nixlore.dev>
References: <16588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16588#issuecomment-355466616
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like amarok has been removed in 6c317b62a3b8eb5007b7655640309441b449dd7b / #32927.  There is still amarok-kf5 (#26436), but I haven't tested that.

However, in the course of researching it, I discovered https://www.clementine-player.org/, which is in nixpkgs and after a bit of testing seems to do the main things I used amarok for.  So, if others are running into this problem, I recommend trying clementine as a replacement.
