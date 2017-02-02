From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Thu, 02 Feb 2017 21:11:31 +0000
Message-ID: <22354.c277085157@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-277085157
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree but it may be very difficult to get rid of this (unknown number of modules depend on this) and this will break users configuration (off the top of my head -- `blueman` installed to `environment.systemPackages` will break). Also one may argue that this is convenient for users (not sure about this one).
