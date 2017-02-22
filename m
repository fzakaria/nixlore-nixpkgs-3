From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Wed, 22 Feb 2017 14:44:31 +0000
Message-ID: <23078.c281688701@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-281688701
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, with this updated version, systemd services are now restarted if the time zone changes.

I don't know if it still makes sense to keep the `TZDIR` variable now that `TZ` is defined. I was hoping that someone who better understands the implications of removing `TZDIR` would comment.
