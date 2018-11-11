From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerd fails to find containerd
Date: Sun, 11 Nov 2018 01:03:08 +0000
Message-ID: <50170.c437634733@nixpkgs.nixlore.dev>
In-Reply-To: <50170@nixpkgs.nixlore.dev>
References: <50170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50170#issuecomment-437634733
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So on non-NixOS systems, they just potentially switched users from a known-good version of `docker-containerd` to whatever version of standalone `containerd` they might be running? Ouch.

Anyway, I see the fix is nice and elegant for NixOS. Thank you!
