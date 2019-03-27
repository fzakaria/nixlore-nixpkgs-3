From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: Add chromecast support
Date: Wed, 27 Mar 2019 02:54:03 +0000
Message-ID: <58365.c476947110@nixpkgs.nixlore.dev>
In-Reply-To: <58365@nixpkgs.nixlore.dev>
References: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365#issuecomment-476947110
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I did see that. I don't think it's the firewall, as google-chrome chromecasts fine. Even VLC via flatpak manages to connect to the chromecast (but fails to encode due to some other error).

I believe mdns is used to find the chromecast automagically.
