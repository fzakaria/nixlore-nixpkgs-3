From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Handbrake 0.9.9
Date: Sun, 04 May 2014 00:04:45 +0000
Message-ID: <2487.c42119926@nixpkgs.nixlore.dev>
In-Reply-To: <2487@nixpkgs.nixlore.dev>
References: <2487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2487#issuecomment-42119926
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I did the splitting up exercise, and removed some extra patches as a result. Several packages got bugfixes, some got extra API that Handbrake uses and the new package libmkv (which afaik is only used by Handbrake) got a breaking API change (afaict). Libbluray and libdvdnav are the only two packages that are still maintained upstream, they have minimal patching.

Compiles cleanly on master.

Thoughts?
