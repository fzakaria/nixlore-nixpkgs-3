From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: create default group if not overridden
Date: Tue, 13 Aug 2019 09:24:49 +0000
Message-ID: <65566.c520760362@nixpkgs.nixlore.dev>
In-Reply-To: <65566@nixpkgs.nixlore.dev>
References: <65566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65566#issuecomment-520760362
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about being late to the game, but is this really a supported workflow? The current syncthing module (and most other modules) are actually system-level modules where the user variable is used to set the system-level user that something runs as, which is not a regular interactive user.
