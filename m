From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Thu, 26 Aug 2021 11:50:55 +0000
Message-ID: <87895.c906339089@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-906339089
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohannesRudolph I’m glad you found it useful. Yes my fix does use pkgs.firefox now, I’m not sure if firefox-wayland has any important changes that my solution misses out on but I just see @colemickens has said there is nothing else extra firefox-wayland does.

I agree that further discussion and perhaps re-opening the issue would help.

Perhaps firefox-wayland should use `MOZ_DBUS_REMOTE` if it doesn’t already?
