From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Mon, 20 Nov 2017 22:02:45 +0000
Message-ID: <19392.c345846489@nixpkgs.nixlore.dev>
In-Reply-To: <19392@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#issuecomment-345846489
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c If memory serves, it was suggested the package should probably be rewritten (and updated*) to run in a container since it handles its own ring0->ring3 de-escalation. I think I tried doing it myself but run into some issues... Well, I was pretty satisfied with the C code security-wise and was running it for a few months without any major problems so I just never got around to doing it.

Eventually, it stalled as I became "distracted" with unrelated low-level work and generally gone inactive with NixOS development.

Seeing how I moved my fax-modem to a RasPi and been running Debian there... Well, it would be a shame to see so much work going to waste but I'll understand if you'd want to close the pull request. Though I wish it could be archived or something in case someone ends up wanting to work on it or something.

* 5.5.9 http://hylafax.sourceforge.net/news/5.5.9.php
