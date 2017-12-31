From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] opencv: 3.3.1 -> 3.4.0
Date: Sun, 31 Dec 2017 13:16:00 +0000
Message-ID: <33225.c354603270@nixpkgs.nixlore.dev>
In-Reply-To: <33225@nixpkgs.nixlore.dev>
References: <33225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33225#issuecomment-354603270
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you also fix the build of `mygui` with `ogre`: `nix-build -E '(import ./. { }).mygui.override { withOgre = true; }'`). (It is needed by `rigsofrods` and `stuntrally`.)
