From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minitube: 2.4 -> 2.9
Date: Fri, 04 May 2018 20:00:16 +0000
Message-ID: <39977.c386717277@nixpkgs.nixlore.dev>
In-Reply-To: <39977@nixpkgs.nixlore.dev>
References: <39977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39977#issuecomment-386717277
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work just fine here, and the first error has disappeared too. Looks like it  was caused by a nonexisting file `~/.local/share/Flavio Tordini/Minitube/functions.js` on startup, which the app seems to create later when you actually watch a video. `aarch64` failure is in a dependency, so I think this is good to merge.
