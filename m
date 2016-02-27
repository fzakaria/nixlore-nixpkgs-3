From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Sat, 27 Feb 2016 00:03:37 +0000
Message-ID: <13474.c189531773@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189531773
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of research; the `InputDevice` section is not yet included in `xserver.nix` at all, so doing it this way would be a bit of work.
Since it’s more than a small insertion and I’m not aquainted with Xorg configuration, I’d rather someone else make that change.
