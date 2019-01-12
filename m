From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: fix functionality for non-GNOME environments
Date: Sat, 12 Jan 2019 23:11:45 +0000
Message-ID: <53857.c453788194@nixpkgs.nixlore.dev>
In-Reply-To: <53857@nixpkgs.nixlore.dev>
References: <53857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53857#issuecomment-453788194
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for your fast feedback!

You're right I guess. I removed the `systemPackages` statement from the `dconf` module. The change to `pulseeffects` fixes the problem for me. With having `programs.dconf.enable = true` I now can use `pulseeffects` in my desktop environments (and actually change Pulse settings).
