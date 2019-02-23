From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Sat, 23 Feb 2019 15:54:24 +0000
Message-ID: <55520.c466663968@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-466663968
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So #55583 caught me by surprise as output names in xrandr changed from `{ DP1, DP2, HDMI2 }` ⇒ `{ DP-1, DP-2, HDMI-2 }` which broke my X session script:

My bad re: not mentioning this in the release notes (I did notice it, but my scripts adapt to this automatically so I didn't think about writing this down)

>Might be worth mentionning this specifically in `nixos/doc/manual/release-notes/rl-1903.xml` ?

Done.
