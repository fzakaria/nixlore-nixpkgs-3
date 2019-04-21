From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeC: fix finding of libraries
Date: Sun, 21 Apr 2019 10:22:42 +0000
Message-ID: <56203.c485240901@nixpkgs.nixlore.dev>
In-Reply-To: <56203@nixpkgs.nixlore.dev>
References: <56203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203#issuecomment-485240901
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still a little skeptical that these belong in all-packages.nix. They aren't packages and they also aren't used by any other packages in all-packages.nix.

We expose everything from `build-support` in `pkgs`, so this is fine.
