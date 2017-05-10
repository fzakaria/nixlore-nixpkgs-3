From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: Fix dataDir being ignored
Date: Wed, 10 May 2017 03:29:27 +0000
Message-ID: <25531.c300363798@nixpkgs.nixlore.dev>
In-Reply-To: <25531@nixpkgs.nixlore.dev>
References: <25531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25531#issuecomment-300363798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this now and it works with as is with the folder permissions, I'm not sure why though. I tested pinning and adding.

I'm not sure how PR's are handled exactly, #21992 has the same intention as this one, but doesn't actually work. With this PR `IPFS_PATH` is indeed only visible to the daemon and the systemd services.
