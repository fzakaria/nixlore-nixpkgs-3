From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix segfault on startup with patchelf 0.19
Date: Sat, 26 Dec 2026 20:22:10 +0000
Message-ID: <584391.c8102424466@nixpkgs.nixlore.dev>
In-Reply-To: <584391@nixpkgs.nixlore.dev>
References: <584391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584391#issuecomment-8102424466
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is no longer an issue, it seems that between 0.19.2 and 0.19.3 the issue was fixed. (tested on master `274c7cf73c55fb4710e3e49d19d8b75cd2a936ee`)
I'm going to close this for now since I can't reproduce this anymore.
