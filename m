From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PapreFS aborts on unstable
Date: Sun, 31 Dec 2017 13:45:05 +0000
Message-ID: <33244.c354604596@nixpkgs.nixlore.dev>
In-Reply-To: <33244@nixpkgs.nixlore.dev>
References: <33244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33244#issuecomment-354604596
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found a fix: add `pkgs.gnome3.gconf` to `services.dbus.packages`. Now there is a problem that all of the options are unavailable, but that is another issue.
