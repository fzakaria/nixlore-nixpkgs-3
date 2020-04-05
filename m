From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer starts on Steam
Date: Sun, 05 Apr 2020 19:02:03 +0000
Message-ID: <83603.c609465521@nixpkgs.nixlore.dev>
In-Reply-To: <83603@nixpkgs.nixlore.dev>
References: <83603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83603#issuecomment-609465521
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some troubleshooting, it seems that this problem is specific to swaywm/wayland. Dota 2 starts without issue on X.Org but when I launch it from sway this error occurs.
