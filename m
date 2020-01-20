From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Mon, 20 Jan 2020 12:40:45 +0000
Message-ID: <77853.c576256936@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-576256936
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you run every piece of software you use as a separate user?

When possible and convenient, yes. I understand that switching to a user service is currently the best solution we have for getting spotifyd to work with pulseaudio. I also understand that the extra logic required for options for different service setups might not be worth it. In that case, I am fine with that and would not object to merging this (once dbus has been made optional).
