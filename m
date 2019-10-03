From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Thu, 03 Oct 2019 06:37:52 +0000
Message-ID: <70216.c537808933@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-537808933
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli ..and now they've released 12.3.4! I'll update to it once the deb has been built.

@bgamari Hm, yeah, that should definitely be purged on startup. I feel like it fits better into #68721, which already tries to address similar migration issues concerning the state directory. That PR also needs a bit of a push. :)
