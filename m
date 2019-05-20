From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: Stop crashing when trying to open dialog boxes
Date: Mon, 20 May 2019 11:59:20 +0000
Message-ID: <61738.c493956458@nixpkgs.nixlore.dev>
In-Reply-To: <61738@nixpkgs.nixlore.dev>
References: <61738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61738#issuecomment-493956458
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I've switched the package to `wrapGAppsHook`. I had to put `gobject-introspection` into `buildInputs` to make it launch, is that the correct place for it?
