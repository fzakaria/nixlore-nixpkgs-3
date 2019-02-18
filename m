From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working
Date: Mon, 18 Feb 2019 05:31:17 +0000
Message-ID: <55975.c464590827@nixpkgs.nixlore.dev>
In-Reply-To: <55975@nixpkgs.nixlore.dev>
References: <55975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55975#issuecomment-464590827
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. ~~Are you running a nixpkgs channel with this: https://github.com/NixOS/nixpkgs/pull/55064/files ?~~ Hm, I guess libva is 2.4 in your output, so you must have that change in. Hm. Is it because I'm running Wayland?
2. I'm not sure I understood your last line. I noticed vaapi was not working in mpv before I installed `libva-utils`. My PR fixes the issue reliably on, my system, anyway, and seems to correspond with the symptoms describe in the intel-vaapi-driver related to the recent change in libva in nixpkgs.
