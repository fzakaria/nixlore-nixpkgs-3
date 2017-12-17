From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Sun, 17 Dec 2017 11:58:17 +0000
Message-ID: <31268.c352250524@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-352250524
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @aszlig 

sorry for the delay, I definitely owe you a beer at the next NixCon! :-)

IIRC this was originally addressed to improve the UX the `xserver` module as "" for "pick first" isn't that intuitive. I'd propose to revert the behavior, but find a better solution than using an empty string as default value, ok?

Unfortunately my time on this weekend is quite limited, so you'd have to wait until next week until I could submit a patch :-)
