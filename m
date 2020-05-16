From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox crashes when opening file picker on first launch
Date: Sat, 16 May 2020 06:43:28 +0000
Message-ID: <87787.c629598025@nixpkgs.nixlore.dev>
In-Reply-To: <87787@nixpkgs.nixlore.dev>
References: <87787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87787#issuecomment-629598025
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'll do some testing when it's next convenient for me to reboot. I'm now on Firefox 76 instead of 75, so I'll see if this crashes on first launch after a reboot, and then next install firefox-wayland to test.
Do I have to remove firefox to install firefox-wayland, or can they co-exist? I am also using the `export MOZ_ENABLE_WAYLAND=1` environment variable via my `.zprofile` already, by the way.
