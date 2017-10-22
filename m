From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma: Experimental Wayland support
Date: Sun, 22 Oct 2017 09:02:54 +0000
Message-ID: <30610.c338462346@nixpkgs.nixlore.dev>
In-Reply-To: <30610@nixpkgs.nixlore.dev>
References: <30610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30610#issuecomment-338462346
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, on a Yoga 2 Pro with intel graphics and the modesetting driver, plasma comes up and is perfectly usable. I'll try it as the daily driver for work tomorrow. 

Only issue is that systemd user units cannot run graphical programs but I'm guessing that has to do with the WAYLAND_DISPLAY variable not being set.
