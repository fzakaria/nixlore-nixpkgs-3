From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: extend darwin compatibility
Date: Mon, 03 Apr 2017 07:43:55 +0000
Message-ID: <24340.c291070680@nixpkgs.nixlore.dev>
In-Reply-To: <24340@nixpkgs.nixlore.dev>
References: <24340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24340#issuecomment-291070680
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to pull the last two packages qtwebkit and qtwebengine out of this PR. The reason is in the way we handle the qmake-mkspecs for the mac plattform. It needs rework in order to have a cleaner setup than the sed-lines in postPatch in `qtbase/default.nix`
